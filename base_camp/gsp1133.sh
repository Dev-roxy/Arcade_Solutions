gcloud config set project 
mkdir ~/webpack-lab && cd $_
mkdir dist
cat << EOF > dist/index.html
<!DOCTYPE html>
<html lang="en">
<head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Webpack Lab</title>
</head>
<body>
  <div class="main-content">
    <img id="imgBrand" alt="Brand Image"/>
    <header>
      <h3>Hectares to Acres<h3>
    <header>
    <form>
      <input placeholder="Hectares" type="number" maxlength="255">
      <button>Convert</button>
    </form>
    <p id=conversion></p>
  </div>
</body>
</html>
EOF

python3 -m http.server 8080 --directory dist

mkdir src

cat << EOF > src/index.js
// Use the values from the HTML page
const formControl = document.querySelector('form');
const inputControl = document.querySelector('input');
const outputControl = document.querySelector('#conversion');

// Set the output to blank when the screen starts
outputControl.textContent = '';

// Handle form processing
formControl.addEventListener('submit', (event) => {
  event.preventDefault();

  if (parseInt(inputControl.value)) {
    const calcResult = (inputControl.value * 2.4711).toFixed(2);
    outputControl.textContent = inputControl.value.toString() + " Hectares is " + calcResult.toString() + " Acres";
  }
})
EOF

cat << EOF > dist/index.html
<!DOCTYPE html>
<html lang="en">
<head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Webpack Lab</title>
</head>
<body>
  <div class="main-content">
    <img id="imgBrand" alt="Brand Image"/>
    <header>
      <h3>Hectares to Acres<h3>
    <header>
    <form>
      <input placeholder="Hectares" type="number" maxlength="255">
      <button>Convert</button>
    </form>
    <p id=conversion></p>
  </div>
  <script src="../src/index.js"></script>
</body>
</html>
EOF

python3 -m http.server 8080 --directory dist
npm init -y
npm install webpack webpack-cli --save-dev

cat << EOF > package.json
{
  "name": "webpack-lab",
  "version": "1.0.0",
  "description": "",
  "main": "index.js",
  "private": true,
    "scripts": {
    "test": "echo \"Error: no test specified\" && exit 1",
    "build": "webpack --mode development"
  },
  "keywords": [],
  "author": "",
  "license": "ISC",
  "type": "commonjs"
}
EOF

npm run build

python3 -m http.server 8080 --directory dist
cat << EOF > dist/index.html
<!DOCTYPE html>
<html lang="en">
<head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Webpack Lab</title>
</head>
<body>
  <div class="main-content">
    <img id="imgBrand" alt="Brand Image"/>
    <header>
      <h3>Hectares to Acres<h3>
    <header>
    <form>
      <input placeholder="Hectares" type="number" maxlength="255">
      <button>Convert</button>
    </form>
    <p id=conversion></p>
  </div>
  <script src="main.js"></script>
</body>
</html>
EOF

python3 -m http.server 8080 --directory dist

cat << EOF > webpack.config.js
const path = require('path')

module.exports = {
  mode : 'development',
  entry: path.resolve(__dirname, 'src/index.js'), 
  output: {
    path: path.resolve(__dirname, 'dist'),
    filename: 'bundle.js',
  },
}
EOF

npm run build
cat << EOF > webpack.config.js
const path = require('path')

module.exports = {
  mode : 'development',
  entry: {
    main: path.resolve(__dirname, 'src/index.js'),
  },
  output: {
    path: path.resolve(__dirname, 'dist'),
    filename: '[name].js',
  },
}
EOF

npm run build
cat << EOF > package.json
{
  "name": "webpack-lab",
  "version": "1.0.0",
  "description": "",
  "main": "index.js",
  "private": true,
    "scripts": {
    "test": "echo \"Error: no test specified\" && exit 1",
    "build": "webpack"
  },
  "keywords": [],
  "author": "",
  "license": "ISC",
  "type": "commonjs"
}
EOF
npm run build
python3 -m http.server 8080 --directory dist

cat << EOF > webpack.config.js
const path = require('path')

module.exports = {
  mode : 'development',
  entry: {
    main: path.resolve(__dirname, 'src/index.js'),
  },
  output: {
    path: path.resolve(__dirname, 'dist'),
    filename: '[name].js',
  },
  module: {
    rules: [
      {
        test: /\.css$/i,
        use: ['style-loader', 'css-loader'],
      },
      {
        test: /\.js$/,
        exclude: /node_modules/, 
        use: {
          loader: 'babel-loader',
          options: {
            presets: ['@babel/preset-env'] 
          }
        }
      },
    ],
  },
};
EOF

npm install --save-dev html-webpack-plugin style-loader css-loader @babel/core @babel/preset-env babel-loader

cat << EOF > src/style.css
* {
  box-sizing: border-box;
}

body {
  background-color: #ffffff;
  font-family: 'Roboto', sans-serif;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100vh;
  overflow: hidden;
  margin: 0;
  padding: 20px;
}

.main-content {
  background-color: #f4f4f4;
  border-radius: 10px;
  box-shadow:  0 10px 20px rgba(0, 0, 0, 0.1), 0 6px 6px rgba(0, 0, 0, 0.1);
  padding: 50px 20px;
  text-align: center;
  max-width: 100%;
  width: 800px;
}


h1 {
  font-size: 32px;
  margin-bottom: 16px;
}

h3 {
  margin: 0;
  opacity: 0.5;
  letter-spacing: 2px;
}

img {
  width: 100px;
  margin-bottom: 20px;
}

.btn {
  background-color: #2fa8cc;
  color: #f4f4f4;
  border: 0;
  border-radius: 10px;
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1), 0 6px 6px rgba(0, 0, 0, 0.1);
  padding: 14px 40px;
  font-size: 16px;
  cursor: pointer;

  &:active {
    transform: scale(0.98);
  }

  &:focus {
    outline: 0;
  }
}

footer {
  color: #888888;
  border-top: 1px solid #eeeeee;
  padding: 16px 0;
}
EOF

cat << EOF > src/index.js 
import './style.css';

// Use the values from the HTML page
const formControl = document.querySelector('form');
const inputControl = document.querySelector('input');
const outputControl = document.querySelector('#conversion');

// Set the output to blank when the screen starts
outputControl.textContent = '';

// Handle form processing
formControl.addEventListener('submit', (event) => {
  event.preventDefault();

  if (parseInt(inputControl.value)) {
    const calcResult = (inputControl.value * 2.4711).toFixed(2);
    outputControl.textContent = inputControl.value.toString() + " Hectares is " + calcResult.toString() + " Acres";
  }
})
EOF

npm run build
python3 -m http.server 8080 --directory dist
mkdir src/assets
gsutil cp gs://spls/gsp1133/blueprint.png src/assets/house-design.png

cat << EOF > src/index.js
import './style.css';
import measure from './assets/house-design.png'

const imgBrand = document.getElementById('imgBrand');
imgBrand.src = measure;

// Use the values from the HTML page
const formControl = document.querySelector('form');
const inputControl = document.querySelector('input');
const outputControl = document.querySelector('#conversion');

// Set the output to blank when the screen starts
outputControl.textContent = '';

// Handle form processing
formControl.addEventListener('submit', (event) => {
  event.preventDefault();

  if (parseInt(inputControl.value)) {
    const calcResult = (inputControl.value * 2.4711).toFixed(2);
    outputControl.textContent = inputControl.value.toString() + " Hectares is " + calcResult.toString() + " Acres";
  }
})
EOF

cat << EOF > webpack.config.js
  module: {
    rules: [
      { 
        test: /\.css$/i,
        use: ['style-loader', 'css-loader'],
      },
      { 
        test: /\.js$/,
        exclude: /node_modules/,
        use: {
          loader: 'babel-loader',
          options: {
            presets: ['@babel/preset-env']
          }
        }
      },
      { 
        test: /\.(png|svg|jpg|jpeg)$/i,
        type: 'asset/resource',
      },
    ],
  },
EOF

npm run build

python3 -m http.server 8080 --directory dist


cat << EOF > webpack.config.js
const path = require('path')
const HtmlWebpackPlugin = require('html-webpack-plugin')

module.exports = {
  mode : 'development',
  entry: {
    main: path.resolve(__dirname, 'src/index.js'),
  },
  output: {
    path: path.resolve(__dirname, 'dist'),
    filename: '[name].js',
    assetModuleFilename: '[name][ext]',
  },
  module: {
    rules: [
      { 
        test: /\.css$/i,
        use: ['style-loader', 'css-loader'],
      },
      { 
        test: /\.js$/,
        exclude: /node_modules/,
        use: {
          loader: 'babel-loader',
          options: {
            presets: ['@babel/preset-env']
          }
        }
      },
      { 
        test: /\.(png|svg|jpg|jpeg)$/i,
        type: 'asset/resource',
      },
    ],
  },
  plugins: [
    new HtmlWebpackPlugin({
      template: 'src/template.html',
      filename: 'index.html',
      inject: false
    })
  ],
};
EOF

cp dist/index.html src/template.html

cat << EOF > src/template.html
<!DOCTYPE html>
<html lang="en">
<head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Webpack Lab</title>
</head>
<body>
  <div class="main-content">
    <img id="imgBrand" alt="Brand Image"/>
    <header>
      <h3>Hectares to Acres<h3>
    <header>
    <form>
      <input placeholder="Hectares" type="number" maxlength="255">
      <button>Convert</button>
    </form>
    <p id=conversion></p>
  </div>
  <script src="main.js"></script>
</body>
</html>
EOF

npm install --save-dev html-webpack-plugin
mv dist backup
npm run build
python3 -m http.server 8080 --directory dist