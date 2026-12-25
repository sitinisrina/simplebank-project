package token

import "time"

// interface for managing tokens
type Maker interface {
	//creates a new token for specific uname and the duration
	CreateToken(username string, duration time.Duration) (string, error)

	// chekcs if the token is valid or not
	VerifyToken(token string) (*Payload, error)
}
