# Pexels Collection Viewer

A Rails application that integrates with the Pexels API to display photos from public collections. Users can enter a Pexels collection ID and view all photos from that collection in a responsive grid layout.

## Features

- 🖼️ View photos from Pexels collections
- 🎨 Responsive grid layout for photo display
- 👤 Display photographer information
- 🔍 Search collections by ID
- 📱 Mobile-friendly interface

## Prerequisites

- Ruby 3.1+ 
- Rails 8.0+
- PostgreSQL
- Pexels API key

## Setup

### 1. Clone the repository
```bash
git clone git@github.com:samuel-sarmah/external-apis.git
cd external-apis
```

### 2. Install dependencies
```bash
bundle install
```

### 3. Database setup
```bash
rails db:create
rails db:migrate
rails db:seed
```

### 4. Environment Configuration
Create a `config/application.yml` file and add your Pexels API key:

```yaml
pexels_api_key: YOUR_PEXELS_API_KEY_HERE
```

To get a Pexels API key:
1. Go to [Pexels API](https://www.pexels.com/api/)
2. Sign up for a free account
3. Generate your API key

### 5. Start the server
```bash
rails server
```

Visit `http://localhost:3000` to use the application.

## Usage

1. Navigate to the home page
2. Enter a valid Pexels collection ID in the form
3. Click "Load collection" to fetch and display photos
4. Photos will be displayed in a responsive grid with photographer information

### Finding Collection IDs

Collection IDs can be found in Pexels collection URLs:
- Example URL: `https://www.pexels.com/collection/nature-12345/`
- Collection ID: `12345`

**Note:** Only public collections can be accessed through the API.

## API Integration

The application uses the Pexels API v1 to fetch collection data:
- Endpoint: `https://api.pexels.com/v1/collections/{collection_id}`
- Authentication: API key via Authorization header
- Response: JSON containing collection metadata and media array

## Technology Stack

- **Backend:** Ruby on Rails 8.0
- **Database:** PostgreSQL
- **API:** Pexels REST API
- **Environment Management:** Figaro gem
- **Frontend:** ERB templates with CSS Grid
- **HTTP Client:** Net::HTTP (Ruby standard library)

## Project Structure

```
app/
├── controllers/
│   └── static_pages_controller.rb    # Handles Pexels API requests
├── views/
│   └── static_pages/
│       └── index.html.erb            # Main interface
└── models/
    └── static_page.rb                # Collection model

config/
├── application.yml                   # Environment variables (Figaro)
└── routes.rb                        # Application routes
```

## Error Handling

The application includes comprehensive error handling for:
- Invalid collection IDs
- Private collections
- API rate limiting
- Network connectivity issues
- Missing API keys

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is open source and available under the [MIT License](LICENSE).
