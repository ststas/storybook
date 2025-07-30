# VISX Chart Components Library

A comprehensive React chart component library built with [VISX](https://visx.dev/) for creating interactive, customizable data visualizations. This project demonstrates advanced chart development experience and serves as an internal component library with full Storybook documentation.

## 🎯 Overview

This project showcases expertise in building sophisticated chart components using the VISX library, featuring three main chart types:

- **XY Charts (Line Charts)** - Multi-line time series visualizations with zoom, pan, and interactive tooltips
- **Radar Charts (Spider Charts)** - Multi-dimensional data visualization with customizable axes and data sets
- **Bar Charts** - Interactive bar visualizations with markers and indicators

## 📊 Chart Components

### XY Charts (Line Charts)
Interactive line charts with advanced features:
- Multi-line support with different curves (linear, smooth)
- Zoom and pan functionality
- Interactive tooltips with vertical guides
- Customizable axes and grid
- Marker points and area fills
- Responsive design

### Radar Charts (Spider Charts)
Multi-dimensional radar visualizations:
- Multiple data sets with different colors
- Customizable variables/axes
- Interactive tooltips
- Support for positive and negative values
- Reference line support
- Responsive polygon rendering

### Bar Charts
Interactive bar chart components:
- Multiple indicators with custom themes
- Marker overlays
- Customizable colors and borders
- Interactive tooltips
- Responsive layout

## 🛠️ Technology Stack

- **React 18** - Modern React with hooks
- **TypeScript** - Full type safety
- **VISX** - Low-level visualization primitives
- **Storybook 9** - Component documentation and development
- **Sass** - Advanced styling with modules
- **Vite** - Fast development and building
- **Docker** - Containerized development and production

## 🚀 Getting Started

### Prerequisites

- Node.js 20 or higher
- Docker and Docker Compose (optional)
- npm or yarn

### Local Development

1. **Install dependencies:**
```bash
npm install
```

2. **Start Storybook in development mode:**
```bash
npm run storybook
```

Storybook will be available at http://localhost:6006

### Docker Development

1. **Build and start the development container:**
```bash
docker-compose up storybook-dev
```

This provides:
- Hot-reload development environment
- Mounted local files for live editing
- Consistent development environment

## 📚 Storybook Documentation

The project includes comprehensive Storybook documentation with:

- **Interactive examples** for each chart type
- **Multiple story variants** showing different use cases
- **Props documentation** with TypeScript types
- **Visual testing** capabilities
- **Responsive design** examples

### Available Stories

- **XY Charts**: Multiple line examples with different curves and interactions
- **Radar Charts**: Positive/negative value examples with multiple data sets
- **Bar Charts**: Various indicator configurations with markers

## 🏗️ Project Structure

```
src/
├── components/
│   └── Charts/
│       ├── BarChart/          # Bar chart components
│       ├── LineChart/         # XY/Line chart components
│       ├── SpiderChart/       # Radar chart components
│       └── index.ts           # Main exports
├── stories/
│   └── charts/
│       ├── BarChart/          # Bar chart stories
│       ├── XYChart/           # Line chart stories
│       └── Radar/             # Radar chart stories
└── helpers/                   # Utility functions
```

## 🎨 Key Features

### Advanced Chart Capabilities
- **Interactive tooltips** with custom renderers
- **Zoom and pan** functionality for XY charts
- **Responsive design** that adapts to container size
- **Customizable themes** with dynamic color generation
- **Type-safe props** with comprehensive TypeScript definitions

### Development Experience
- **Hot reload** during development
- **Component isolation** in Storybook
- **TypeScript integration** for better DX
- **Modular architecture** for easy maintenance

## 📦 Available Scripts

- `npm run storybook` - Start Storybook development server
- `npm run build-storybook` - Build static Storybook files
- `npm run build` - Build the project
- `npm run lint` - Run ESLint
- `npm run preview` - Preview the production build

## 🐳 Docker Commands

### Development
```bash
# Start development environment
docker-compose up storybook-dev

# Start in detached mode
docker-compose up -d storybook-dev

# View logs
docker-compose logs -f storybook-dev
```

### Production
```bash
# Start production environment
docker-compose up storybook-prod

# Build static files and serve with nginx
docker-compose up -d storybook-prod
```

## 🔧 Configuration Files

- `Dockerfile` - Production Docker configuration
- `Dockerfile.dev` - Development Docker configuration
- `docker-compose.yml` - Multi-service orchestration
- `nginx.conf` - Production web server configuration
- `.storybook/` - Storybook configuration
- `vite.config.ts` - Build tool configuration

## 🎯 Use Cases

This library is designed for:
- **Internal dashboards** requiring complex data visualization
- **Analytics applications** with interactive charts
- **Data exploration tools** with zoom and pan capabilities
- **Multi-dimensional data** visualization (radar charts)
- **Time series analysis** with multiple data streams

## 🤝 Contributing

1. Create a new branch for your feature
2. Add new chart components or enhance existing ones
3. Include comprehensive Storybook stories
4. Ensure TypeScript types are properly defined
5. Submit a pull request with detailed description

## 📄 License

This project is for internal use and demonstrates advanced chart component development with VISX and React.

---

Built with ❤️ using [visx](https://visx.dev/) and [Storybook](https://storybook.js.org/)
