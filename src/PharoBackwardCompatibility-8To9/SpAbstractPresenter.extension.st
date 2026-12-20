Extension { #name : 'SpAbstractPresenter' }

{ #category : '*PharoBackwardCompatibility-8To9' }
SpAbstractPresenter >> build [
	"Build the widget of the presenter. Pharo 10 renamed #buildWithSpec into this method."

	^ self buildWithSpec
]

{ #category : '*PharoBackwardCompatibility-8To9' }
SpAbstractPresenter >> open [
	"Open the presenter in a window. Pharo 10 renamed #openWithSpec into this method."

	^ self openWithSpec
]
