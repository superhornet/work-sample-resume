#!/bin/bash
set -e
cd ..
PROJECT_NAME="work-sample-resume"

# Create folders
mkdir -p $PROJECT_NAME/src/browser/ts
mkdir -p $PROJECT_NAME/src/main/ts/libs
mkdir -p $PROJECT_NAME/src/main/ts/controllers
mkdir -p $PROJECT_NAME/src/main/ts/routes
mkdir -p $PROJECT_NAME/src/main/ts/types
mkdir -p $PROJECT_NAME/src/main/views
mkdir -p $PROJECT_NAME/src/scss

# -------------------------
# .env
# -------------------------
cat > $PROJECT_NAME/.env <<'EOF'
NODE_ENV=development
# Node.js server configuration
SERVER_PORT=3000
EOF

# -------------------------
# .editorconfig
# -------------------------
cat > $PROJECT_NAME/.editorconfig <<'EOF'
# EditorConfig is awesome: https://EditorConfig.org

# top-most EditorConfig file
root = true

[*]
indent_style = space
indent_size = 4
end_of_line = crlf
charset = utf-8
trim_trailing_whitespace = true
insert_final_newline = true

[*.pug]
indent_size = 2

[*.sql]
indent_size = 2

[*.json]
indent_size = 2
EOF

# -------------------------
# package.json
# -------------------------
cat > $PROJECT_NAME/package.json <<'EOF'
{
  "name": "work-sample-resume",
  "version": "1.0.0",
  "description": "Resume and work samples",
  "main": "dist/js/index.js",
  "scripts": {
    "test": "echo \"Error: no test specified\" && exit 1",
    "doc": "typedoc --tsconfig tsconfig.server.json --plugin typedoc-plugin-rename-defaults --entryPoints src/main/ts/index.ts",
    "clean": "node clean.js",
    "copy-folder": "node copyFolder.js",
    "lint": "eslint . --ext .ts",
    "tsc:server": "node ./node_modules/typescript/bin/tsc -p tsconfig.server.json",
    "tsc:client": "node ./node_modules/typescript/bin/tsc -p tsconfig.frontend.json",
    "build": "node build.js",
    "build:sass": "sass src/scss/:dist/public/css/ --no-source-map",
    "packageFE": "node buildFrontend.js",
    "dev:start": "npm-run-all clean lint tsc:server tsc:client copy-folder build:sass start",
    "dev": "nodemon --watch src -e ts,scss,pug --exec npm run dev:start",
    "devC": "concurrently \"npm run package\" \"npm run build\"",
    "package": "npm-run-all clean copy-html packageFE build:sass",
    "start": "node ."
  },
  "repository": {
    "type": "git",
    "url": "git+https://github.com/superhornet/work-sample-resume.git"
  },
  "keywords": [],
  "author": "",
  "license": "ISC",
  "type": "module",
  "bugs": {
    "url": "https://github.com/superhornet/work-sample-resume/issues"
  },
  "homepage": "https://github.com/superhornet/work-sample-resume#readme",
  "overrides": {
    "@cucumber/cucumber": "^11.2.0",
    "fast-xml-parser": "latest",
    "mockery": "latest",
    "tmp": "^0.2.3",
    "uuid": "^14"
  },
  "dependencies": {
    "express": "^5.2.1",
    "pug": "^3.0.4"
  },
  "devDependencies": {
    "@eslint/eslintrc": "^3.3.5",
    "@eslint/js": "^10.0.1",
    "@types/express": "^5.0.6",
    "@types/node": "^25.6.0",
    "@typescript-eslint/eslint-plugin": "^8.59.2",
    "@typescript-eslint/parser": "^8.59.2",
    "concurrently": "^9.2.1",
    "esbuild": "^0.28.0",
    "eslint": "^10.3.0",
    "nodemon": "^3.1.14",
    "npm-run-all": "^4.1.5",
    "sass": "^1.99.0",
    "ts-node": "^10.9.2",
    "typedoc": "^0.28.19",
    "typedoc-plugin-rename-defaults": "^0.7.3",
    "typescript": "^6.0.3",
    "typescript-eslint": "^8.59.2"
  }
}

EOF

# -------------------------
# tsconfig.json
# -------------------------
cat > $PROJECT_NAME/tsconfig.json <<'EOF'
{
    // Visit https://aka.ms/tsconfig to read more about this file
    "compilerOptions": {
        // File Layout
        // Environment Settings
        // See also https://aka.ms/tsconfig/module
        //"types": [],
        "types": [
            "node"
        ],
        // For nodejs:
        // and npm install -D @types/node
        // Other Outputs
        // Stricter Typechecking Options
        "noEmit": false,
        "allowImportingTsExtensions": true,
        "resolveJsonModule": true,
        "noUncheckedIndexedAccess": true,
        "exactOptionalPropertyTypes": true,
        // Style Options
        "noImplicitReturns": true,
        "noImplicitOverride": true,
        "noUnusedLocals": true,
        "noUnusedParameters": false,
        "noFallthroughCasesInSwitch": true,
        // "noPropertyAccessFromIndexSignature": true,
        // Recommended Options
        "strict": true,
        "rewriteRelativeImportExtensions": true,
        "verbatimModuleSyntax": true,
        "isolatedModules": true,
        "noUncheckedSideEffectImports": true,
        "moduleDetection": "force",
        "skipLibCheck": true,
    },
}
EOF

# -------------------------
# tsconfig.server.json
# -------------------------
cat > $PROJECT_NAME/tsconfig.server.json <<'EOF'
{
    "extends": "./tsconfig.json",
    "typedocOptions": {
        "out": "docs"
    },
    "compilerOptions": {
        "rootDir": "./src/main/ts",
        "outDir": "./dist/js",
        "moduleResolution": "nodenext",
        "module": "nodenext",
        "target": "esnext",
        "lib": [
            "ESNext",
            "DOM",
        ],
        "sourceMap": true,
        "declaration": true,
        "declarationMap": true,
        "types": [
            "node",
        ]
    },
    "include": [
        "src/main/ts/**/*",
    ]
}
EOF

# -------------------------
# tsconfig.frontend.json
# -------------------------
cat > $PROJECT_NAME/tsconfig.frontend.json <<'EOF'
{
    "extends": "./tsconfig.json",
    "compilerOptions": {
        "rootDir": "src/browser/ts",
        "outDir": "./dist/public/js",
        "module": "esnext",
        "target": "esnext",
        "lib": [
            "dom",
            "ESNext"
        ],
        "types": [
            "@types/node"
        ],
        "sourceMap": false,
        "declaration": false,
        "declarationMap": false,
        "allowSyntheticDefaultImports": true,
    },
    "include": [
        "src/browser/**/*.ts"
    ],
    "exclude": [
        "tests/feature"
    ]
}
EOF

# -------------------------
# clean.js
# -------------------------
cat > $PROJECT_NAME/clean.js <<'EOF'
// clean.js
import * as fs from "node:fs";
import * as path from "node:path";
import * as console from "node:console";
import * as process from "node:process";

const folders = [
    path.join('.', 'dist'),
    path.join('.', 'docs')
]
try {
    for (const folder of folders) {
        if (fs.existsSync(folder)) {
            fs.rmSync(folder, { recursive: true, force: true });
            console.log(`Deleted folder: ${folder}`);
        } else {
            console.log(`Folder not found: ${folder}`);
        }
    }

} catch (err) {
    console.error(`Error deleting folder: ${err.message}`);
    process.exit(1);
}
EOF

# -------------------------
# copyFolder.js
# -------------------------
cat > $PROJECT_NAME/copyFolder.js <<'EOF'
import { cpSync } from "node:fs";

cpSync('src/main/views', 'dist/js/views', { recursive: true });
cpSync('assets/graphics', 'dist/public/i', { recursive: true });
cpSync('assets/js', 'dist/public/js', { recursive: true });
cpSync('assets/fonts', 'dist/public/fonts', { recursive: true });
cpSync('assets/scss', 'src/scss', { recursive: true });
EOF

# -------------------------
# buildFrontend.js
# -------------------------
cat > $PROJECT_NAME/buildFrontend.js <<'EOF'
// build.js
import { build } from "esbuild";

import console from "node:console";
import process from "node:process";

// Run esbuild
await build({
    entryPoints: ["src/browser/ts/index.ts"], // Entry file
    bundle: true,                   // Bundle all dependencies
    minify: true,                   // Minify output
    outfile: "dist/public/js/s.min.js",    // Output file
    platform: "node",               // Target Node.js
    target: "node24",               // Node.js 24 syntax
    sourcemap: false,               // No source map for minified build
    format: "esm",                  // Output as ES module
    plugins: []
}).then(() => {
    console.log("✅ Build complete: dist/public/js/s.min.js");
}).catch((err) => {
    console.error("❌ Build failed:", err);
    process.exit(1);
});
EOF

# -------------------------
# build.js
# -------------------------
cat > $PROJECT_NAME/build.js <<'EOF'
import { build } from 'esbuild';
import console from 'node:console';
import process from 'node:process';

// Run esbuild to bundle and minify TypeScript into one file
try {
    await build({
        entryPoints: ['src/main/ts/index.ts'], // Entry TypeScript file
        bundle: true,                  // Bundle all dependencies
        minify: true,                   // Minify output
        platform: 'node',               // Target Node.js
        target: 'node24',               // Optimize for Node.js 24
        outfile: 'dist/server.min.js',     // Output file
        format: 'esm',                  // Output as ES module
        sourcemap: false,               // Disable source maps for smallest size
        external: ['fs', 'path', 'os', 'crypto', 'dotenv']
    });
    console.log('✅ Build complete: dist/server.min.js');
} catch (err) {
    console.error('❌ Build failed:', err);
    process.exit(1);
}
EOF

# -------------------------
# src/main/ts/libs/JSONResponse.ts
# -------------------------
cat > $PROJECT_NAME/src/main/ts/libs/JSONResponse.ts <<'EOF'
import type { Request, Response } from "express";
class JSONResponse {

  public static goodToGo(req: Request, res: Response, message: string, data: JSON | null) {
    res.status(200).json({
      code: 200,
      data,
      message: message || "OK"
    });
  }
  public static creationSuccess(req: Request, res: Response, message: string, data: JSON | null) {
    res.status(201).json({
      code: 201,
      data,
      message: message || "created"
    });
}
public static updateSuccess(req: Request, res: Response, message: string, data: JSON | null) {
    res.status(202).json({
        code: 202,
        data,
        message: message || "accepted"
    });
}
public static noContent(req: Request, res: Response, message: string, data: JSON | null) {
    res.status(204).json({
        code: 204,
        data,
        message: message || "no content"
    });
}
public static badRequest(req: Request, res: Response, message: string | null, data: JSON | null) {
    res.status(400).json({
        code: 400,
        data,
        message: message || "bad request",
    });
}
public static unauthorized(req: Request, res: Response, message: string, data: JSON | null) {
    res.status(403).json({
        code: 403,
        data,
        message: message || "forbidden",
        req: req.body
    });
}
public static notFound(req: Request, res: Response, message: string, data: JSON | null){
    res.status(404).json({
        code: 404,
        data,
        message: message || "not found",
        req: req.originalUrl
    })
}
public static serverError(req: Request, res: Response, message: string, data: JSON | null) {
    res.status(500).json({
        code: 500,
        data,
        message: message || "internal server error",
        req: req.originalUrl,
    });
}
public static notImplemented(req: Request, res: Response, message: string, data: JSON | null) {
    res.status(501).json({
        code: 501,
        data,
        message: message || "not implemented",
        req: req.originalUrl,
    });
  }
}

export default JSONResponse;
EOF

# -------------------------
# src/main/ts/libs/HTMLStatusError.ts
# -------------------------
cat > $PROJECT_NAME/src/main/ts/libs/HTMLStatusErrror.ts <<'EOF'
import type { Request, Response } from "express";
import JSONResponse from "./JSONResponse.ts";
/**
 * Custom Error so that
 * a status code can be passed with Error
 */
export class HTMLStatusError extends Error {
    private _statusCode!: number;
    public get statusCode() {
        return this._statusCode;
    }
    public set statusCode(value) {
        this._statusCode = value;
    }
    constructor(message: string, statusCode: number) {
        super(message);
        this.statusCode = statusCode;
    }
}
export function processError(req: Request, res: Response, error: HTMLStatusError) {
    if (error instanceof HTMLStatusError) {
        switch (error.statusCode.toString()) {
            case "400":
                JSONResponse.badRequest(req, res, error.message, null);
                break;
            case "403":
                JSONResponse.unauthorized(req, res, error.message, null);
                break;
            case "404":
                JSONResponse.notFound(req, res, error.message, null);
                break;
            case "501":
                JSONResponse.notImplemented(req, res, error.message, null);
                break;
            default:
                break;
        }
    }else{
        JSONResponse.serverError(req, res, (error as Error).message, null);
    }
}
EOF

# -------------------------
# src/main/ts/libs/Validator.ts
# -------------------------
cat > $PROJECT_NAME/src/main/ts/libs/Validator.ts <<'EOF'
import type { ValidatorOptionsTypes } from "../types/ValidatorOptionsTypes.ts";

export class Validator {
    private _version: string = "";
    private _options!: ValidatorOptionsTypes;
    constructor(options: ValidatorOptionsTypes) {
        this.version = options?.version;
        this.options = options || {
        version: "1.0",
        stringValidation: {
            minLength: 2,
            maxLength: 255,
            locale: "en-us",
        },
        emailValidation: {
            domainMinLength: 2,
            domainMaxLength: 10,
        },
        numberValidation: {
            integerMin: -2147483648,
            integerMax: 2147483648,
            floatMin: -2147483648,
            floatMax: 2147483648,
        }
    };
    }
    public get options(): ValidatorOptionsTypes {
        return this._options;
    }
    public set options(value: ValidatorOptionsTypes) {
        this._options = value;
    }
    public get version(): string {
        return this._version;
    }
    public set version(value: string) {
        this._version = value;
    }
    /**
     * stripHtml
     *
     * @param str
     * @returns string
     */
    public stripHtml(str: string): string {
        if (typeof str !== "string") {
            throw new TypeError("Input must be a string.");
        }
        return str
            .replaceAll('&', "{ampersand}")
            .replaceAll('>', `{greater_than}`)
            .replaceAll('<', "{less_than}")
            .replaceAll('"', "{inch_mark}")
            .replaceAll('\'', "{foot_mark}")
            .replaceAll('/', "{solidus}")
            .replaceAll(';', "{semicolon}");
    }
    /**
     * stringValidate
     *
     * @param str
     * @returns boolean
     */
    public stringValidate(str: string): boolean {
        let isValid = true;
        //console.log(this.options);
        const stringOptions = this.options.stringValidation;
        if (typeof str !== "string") { isValid = false; }

        if (stringOptions && str.length < stringOptions.minLength) { isValid = false; }
        if (stringOptions && str.length > stringOptions.maxLength) { isValid = false; }

        return isValid;
    }
    /**
     * emailValidate
     *
     * @param str
     * @returns boolean
     */
    public emailValidate(str: string): boolean {
        if (typeof str !== "string" || str.length === 0) {
            throw new TypeError("Input must be of type string");
        }
        const emailRegex: RegExp = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (!emailRegex.test(str)) {
            throw new TypeError("Input is not in the format of a valid email");
        }
        const [userid, host] = str.split("@");
        if (!userid && !host) {
            return false;
        }
        return true;
    }
}
EOF

# -------------------------
# src/main/ts/types/ValidatorOptionsTypes.ts
# -------------------------
cat > $PROJECT_NAME/src/main/ts/types/ValidatorOptionsTypes.ts <<'EOF'
export interface ValidatorOptionsTypes {
    version: string;
    stringValidation: {
        minLength: number,
        maxLength: number,
        locale?: string,
    };
    emailValidation?: {
        domainMinLength: number,
        domainMaxLength: number,
    };
    numberValidation?: {
        integerMin: number,
        integerMax: number,
        floatMin: number,
        floatMax: number
    };
}
EOF

# -------------------------
# src/main/views/index.pug
# -------------------------
cat > $PROJECT_NAME/src/main/views/index.pug <<'EOF'
html
  head
    title Caleb King—Developer/Designer
    meta(charset='UTF-8' )
    meta( name='viewport', content='width=device-width, initial-scale=1.0' )
    link( href='css/webfonts.css', rel='stylesheet', type='text/css')
    link( href='css/style.css', rel='stylesheet', type='text/css' )
    link( href='css/grid_flow.css', rel='stylesheet', type='text/css')
    script(type='javascript', src='js/0-antipollution.js')
    script(type='javascript', src='js/1-scrollbarhandler.js')
    script(type='javascript', src='js/hideaddressbar.js')
  body(lang='en')
    div.loading
      h3 loading
      p 0%
    div#root
      #container-nav
        section#nav
          h3 Caleb King
      #container-header
        header#masthead
          h1 Hi, I'm Caleb
          h2 A South Florida-based creator with a talent for coding, typography, art, and data.
      #container-content
        article#content
          section#portfolio.group
            header
              h3 My Portfolio
              p I have been working on some of these things lately.
            article
              h4 Orion by Devana, My thesis
              figure
                img(src="i/devana-project.png")
            article
              h4 Jacksonville MoSH concept
              figure
                img(src="i/jaxmosh-project.png")
            article
              h4 Design concept=Storey
              figure
                img(src="i/storey-project.png")
            article
              h4 Creating study materials
              figure
                img(src="i/quiz-project.png")
            article
              h4 Random color palettes
              figure
                img(src="i/palette-project.png")
            article
              h4 Novaville typeface
              figure
                img(src="i/specimens.png")
            header
              h3 Recent Work
              p I have worked on some of these projects in my career, recently.
            article
              h4 sumitomo.com spec prototype
              figure
                img(src="i/sumitomo-project.png")
            article
              h4 tirekingdomexpress.com
              figure
                img(src="i/tke-project.png")
            article
              h4 carrolltire.com
              figure
                img(src="i/carroll-project.png")
            article
              h4 HTML5 Video sans-plugin
              figure
                img(src="i/think-green-project.png")
            article
              h4 Winter-Spring animation
              figure
                img(src="i/springtime-project.png")
            article
              h4 Bright Signs digital board
              figure
                img(src="i/brightsign-project.png")
          section#resume.group
            header
              h3 My Resume
              p Current/Previous positions and skill set
            article
              .box
                h4 Currently
                h5 Programmer
                h6 Devana
                p Node/NGINX/Databases
            article
              .box
                h4 Previously
                h5 Developer/Designer
                h6 Steeda Autosports
                p PHP/HTML/JavaScript/Photographer
            article
              .box
                h4 Previously
                h5 Student, Full-time
                h6 Lynn University
                p M.F.A. in Graphic / Web Design
            article
              .box
                h4 Previously
                h5 Senior Software Architect
                h6 Gehring Group
                p Full-stack Developer
            article
              .box
                h4 Previously
                h5 Front-end Developer
                h6 TBC Corporation
                p Full-stack Developer
            article
              .box
                h4 Previously
                h5 UI Developer
                h6 Citrix Systems
                p Software billing service UI.
            article
              .box
                h4 Previously
                h5 Database Administrator/Developer
                h6 Law Office of Elizabeth R. Wellborn
                p PHP Developer and MSSQL Administrator.
            article
              .box
                h4 Previously
                h5 Java Production Support Engineer
                h6 Motionpoint Corporation
                p Maintained alternate-language websites and back end translation as well as functionality for various clients.
            article
              .box
                h4 Previously
                h5 Sailor
                h6 United States Navy
                p Aviation Electronics Technician 2nd Class, based at Naval Air Station Jacksonville. Repaired communications, navigation, instrumentation, and armament electronics.
            article#skills
              h4 Skills
              ul
                li Object-oriented Design and Development
                li Responsive Web Design
                li Workflow implementation
                li MS SQL Server, MySQL, SQLite databases
                li HTML5, CSS & JavaScript
                li CSS Frameworks like Bootstrap & jQuery UI
                li Javascript Frameworks Angular2, Vue2.0, Dojo, React, Node
                li Javascript Libraries jQuery, Underscore, Backbone
                li C/C++, Java, C#, R, Ruby, Perl, Python, Typescript
            footer
              p
                For a full work history, have a look at my
                a(href="docs/resume.pdf") Resume Handout
                |&nbsp;or&nbsp;
                a(href="https=/www.linkedin.com/kingcalebi") LinkedIn Profile
        #container-footer
          footer#colophon
            p &copy; #{new Date().getUTCFullYear()} Caleb King. All rights reserved.
            p Fill out a form here to get in touch.
    script(type='module', src='js/index.js')
EOF

# -------------------------
# src/browser/ts/index.ts
# -------------------------
cat > $PROJECT_NAME/src/browser/ts/index.ts <<'EOF'
import { ScrollbarHandler } from "./ScrollBarHandler.ts";
import { AntiPollution } from "./AntiPollution.ts";
(()=>{
    ScrollbarHandler.registerCenteredElement(document.getElementById('root') as HTMLElement);

const ck = new AntiPollution();
// ck.assert(4 === 2+2);
// console.log(ck);
})();EOF

# -------------------------
# src/browser/ts/ScrollBarHandler.ts
# -------------------------
cat > $PROJECT_NAME/src/browser/ts/ScrollBarHandler.ts <<'EOF'
export class ScrollbarHandler {
    private _cachedWidth = 0;
    private readonly _element: HTMLElement;
    private readonly _scrollArea: HTMLElement | null;
    private readonly _sidebar: HTMLElement | null;
    private readonly _originalMinWidth: number;
    private _adjustment_scheduled = false;

    constructor(element: HTMLElement) {
        this._element = element;
        this._scrollArea = this._element?.parentElement;
        this._sidebar = document.getElementById('sidebar');
        const style = globalThis.getComputedStyle(this._element);
        // Note: assumes values were set in pixels
        this._originalMinWidth = Number.parseInt(style.getPropertyValue('min-width')) || 0;
        window.addEventListener('resize', this.adjust.bind(this), true);
        if (this._scrollArea && this._sidebar)
            this._scrollArea.addEventListener('scroll', this.adjust.bind(this), true);
    }

    /**
     * registerCenteredElement
     */
    static registerCenteredElement(el: HTMLElement) {
        const centeredElement = new ScrollbarHandler(el);
        centeredElement.adjust();
    }
    /**
     * get
     */
    public get scrollbarWidth() {
        if (this._cachedWidth)
            return this._cachedWidth;
        const element = document.createElement('div');
        element.style.position = 'absolute';
        element.style.left = '-1000px';
        element.style.width = '200px';
        element.style.height = '200px';
        element.style.overflow = 'auto';
        const subElement = document.createElement('div');
        subElement.style.height = '500px';
        element.appendChild(subElement);
        document.body.appendChild(element);
        const width = element.getBoundingClientRect().width;
        const inner_width = subElement.getBoundingClientRect().width;
        element.remove();
        this._cachedWidth = width - inner_width;
        return this._cachedWidth;
    }

    private adjust(): void {
        if (!this._element?.style || this._adjustment_scheduled)
            return;

        this._adjustment_scheduled = true;
        globalThis.requestAnimationFrame(this.actual_adjust_bound);
    }

    private get actual_adjust_bound() {
        return this.actual_adjust.bind(this);
    }

    private actual_adjust() {
        this._adjustment_scheduled = false;
        const availableWidth = window.innerWidth - this.scrollbarWidth;
        const elementWidth = this._element.getBoundingClientRect().width;
        this._element.style.marginInlineStart = Math.max(0, Math.floor((availableWidth - elementWidth) / 2)) + 'px';

        if (this._sidebar && this._scrollArea) {
            if (document.documentElement.dir === 'rtl')
                this._sidebar.style.marginInlineStart = this._scrollArea?.clientWidth +
                    this._scrollArea?.scrollLeft - this._scrollArea?.scrollWidth + 'px';
            else
                this._sidebar.style.marginInlineStart = -1 * this._scrollArea.scrollLeft + 'px';

            this._sidebar.style.bottom = this._scrollArea.clientWidth < this._originalMinWidth ?
                this.scrollbarWidth + 'px' : '';
        }
    }

    public isRegistered() {
        return this._element !== null;
    }

}
EOF

# -------------------------
# src/browser/ts/AntiPollution.ts
# -------------------------
cat > $PROJECT_NAME/src/browser/ts/AntiPollution.ts <<'EOF'
export class AntiPollution {
    private calebking;
    constructor() {
        if (this.calebking === "undefined") {
            this.calebking = {};
        }
        this.namespace(["network"]);
    }
    /**
     * namespace
     */
    public namespace(argv: Array<string>) {
        const args = argv;
        const obj = new Map<string, object>();
        let arr: Array<string>;
        for (const element of args) {
            arr = ("" + element).split("."); //split the args
            obj.set("calebking", {});

            for (let j = (arr[0] === "calebking") ? 1 : 0; j < arr.length; j = j + 1) {
                obj.set(arr[j] as string, {});
                //obj = obj[arr[j]];
            }
        }
        this.calebking =  obj;
    }
    /**
     * assert
     */
    public assert(shouldBeTrue: boolean) {
        if(shouldBeTrue !== true){
            try {
                throw new Error("False condition");
            } catch (e) {
                const frames:Array<string>|undefined = (e as Error).stack?.split("@");
                frames?.shift();
                frames?.shift();
                throw new Error(`assert failed\n ${frames?.join("\n")}`, { cause: e });
            }
        }
    }
}
EOF

# -------------------------
# src/main/ts/index.ts
# -------------------------
cat > $PROJECT_NAME/src/main/ts/index.ts <<'EOF'
import { App } from './App.ts';
import { loadEnvFile } from 'node:process';
// Load variables from .env into process.env
loadEnvFile('.env');

// port available to the node.js runtime like an environment variable
const port: string | undefined = process.env.SERVER_PORT;

/**
 * Listen method:
 *
 * @param port
 * @param lambda
 * Starts the Express server
 */
new App().express.listen(port, () => {
    // tslint:disable-next-line:no-console
    console.log(`server started at http://localhost:${port}`);
});
EOF

# -------------------------
# src/main/ts/App.ts
# -------------------------
cat > $PROJECT_NAME/src/main/ts/App.ts <<'EOF'
import express from "express";
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import {router as defaultRouter} from "./controllers/default.ts";
const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
/**
 * @class App
 *
 */
export class App {
    public express;
    public applicationName = "Resume and work sample application";

    /**
     * Sets up the App object attributes,
     * Loads routes and middleware,
     * Initializes the database.
     */
    constructor() {
        this.express = express();
        this.loadRoutes();
        // Set Pug (Jade) as the view engine
        this.express.set('views', path.join(__dirname, 'views'));
        this.express.set('view engine', 'pug');

        // Serve static files
        this.express.use(express.static(path.join(__dirname, '../public')));
    }

    /**
     * Enable .json() for req.body content.
     * Enable urlencoded() for future use.
     * Set up routes
     */
    public loadRoutes(): void {
        this.express.use(express.json());
        this.express.use(express.urlencoded());
        this.express.use("/", defaultRouter);
    }
}
EOF

# -------------------------
# src/main/ts/controllers/default.ts
# -------------------------
cat > $PROJECT_NAME/src/main/ts/controllers/default.ts<<EOF
import * as express from "express";
import JSONResponse from "../libs/JSONResponse.ts";

export const router = express.Router();

/**
 * Route for /health
 */
router.get("/health", (req, res) => {
  try {
    res.header("Access-Control-Allow-Origin", "http://localhost:8080"); // or specific domain
    res.header("Access-Control-Allow-Methods", "GET, POST, PUT, DELETE");

    JSONResponse.goodToGo(req, res, "API Healthy", null);
  } catch (error) {
        JSONResponse.badRequest(req, res, (error as Error).message, null);
  }
});

router.get('/', (_req, res) => {
    res.render('index', { title: 'Finance Desk' });
});
EOF

# -------------------------
# eslint.config.mjs
# -------------------------
cat > $PROJECT_NAME/eslint.config.mjs <<'EOF'
import { defineConfig } from "eslint/config";
import typescriptEslint from "@typescript-eslint/eslint-plugin";
import tsParser from "@typescript-eslint/parser";
import path from "node:path";
import { fileURLToPath } from "node:url";
import js from "@eslint/js";
import { FlatCompat } from "@eslint/eslintrc";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const compat = new FlatCompat({
    baseDirectory: __dirname,
    recommendedConfig: js.configs.recommended,
    allConfig: js.configs.all,
});

export default defineConfig([{
    extends: compat.extends(
        "eslint:recommended",
        "plugin:@typescript-eslint/recommended",
    ),
    ignores: [
        "assets/**",
    ],
    plugins: {
        "@typescript-eslint": typescriptEslint,
    },

    languageOptions: {
        parser: tsParser,
    },
    rules: {
    },
}]);
EOF

# -------------------------
# Install dependencies
# -------------------------
cd $PROJECT_NAME
npm install
echo "🚀 Starting development mode with hot-reload..."

npm run dev
