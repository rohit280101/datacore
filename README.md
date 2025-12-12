# DataCore

Full-stack enterprise data management and analytics platform enabling organizations to connect, transform, analyze, and visualize data from multiple sources. Combines a robust Python/Flask backend with a modern React/TypeScript frontend.

## Features

- **Data Ingestion**: Connect to multiple data sources (SQL, NoSQL, APIs, Files)
- **Data Transformation**: ETL pipelines and data cleaning tools
- **Analytics Engine**: Aggregation, filtering, and statistical analysis
- **Visualization Dashboard**: Interactive charts and dashboards
- **Real-time Updates**: WebSocket-based real-time data streaming
- **User Management**: Role-based access control
- **Data Export**: Export to multiple formats (CSV, Excel, JSON)

## Tech Stack

### Backend
- Python
- Flask (REST API)
- SQLAlchemy (ORM)
- PostgreSQL/MongoDB
- Celery (Task Queue)

### Frontend
- React
- TypeScript
- Redux (State Management)
- Recharts (Visualization)
- Tailwind CSS

## Installation

### Backend
```bash
cd backend
pip install -r requirements.txt
flask run
```

### Frontend
```bash
cd frontend
npm install
npm start
```

## Project Structure

```
.
├── backend/
│   ├── app/
│   │   ├── api/
│   │   ├── models/
│   │   ├── services/
│   │   └── routes/
│   ├── tests/
│   ├── requirements.txt
│   └── config.py
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── services/
│   │   └── types/
│   ├── public/
│   └── package.json
├── docker-compose.yml
└── README.md
```

## API Documentation

API endpoints are documented in `/backend/docs/api.md`

## Deployment

See [DEPLOYMENT.md](DEPLOYMENT.md) for deployment instructions.

## License

MIT
