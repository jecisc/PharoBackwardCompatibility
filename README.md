# Pharo Backward Compatibility

Pharo Backward Compatibility is a project to backport recent Pharo API to older versions of Pharo. 

The goal is to be able to use the latest API without breaking compatibility with previous version of Pharo. Do not hesitate to suggest new methods to backport!

- [Pharo Backward Compatibility](#pharo-backward-compatibility)
	- [Installation](#installation)
	- [Documentation](#documentation)
		- [Up to Pharo 6](#up-to-pharo-6)
		- [Up to Pharo 7](#up-to-pharo-7)
		- [Up to Pharo 8](#up-to-pharo-8)
		- [Up to Pharo 9](#up-to-pharo-9)
		- [Up to Pharo 10](#up-to-pharo-10)
		- [Up to Pharo 11](#up-to-pharo-11)
		- [Up to Pharo 12](#up-to-pharo-12)
		- [Up to Pharo 13](#up-to-pharo-13)
		- [Up to Pharo 14](#up-to-pharo-14)
	- [Version management](#version-management)
	- [Smalltalk versions compatibility](#smalltalk-versions-compatibility)
	- [Contact](#contact)

## Installation

To install the project in your Pharo image execute:

```Smalltalk
    Metacello new
    	githubUser: 'jecisc' project: 'PharoBackwardCompatibility' commitish: 'v1.x.x' path: 'src';
    	baseline: 'PharoBackwardCompatibility';
    	load
```

To add it to your baseline:

```Smalltalk
    spec
    	baseline: 'PharoBackwardCompatibility'
    	with: [ spec repository: 'github://jecisc/PharoBackwardCompatibility:v1.x.x/src' ]
```

Note that you can replace the #v1.x.x by another branch such as #development or a tag such as #v1.0.0, #v1.? or #v1.1.?.

## Documentation

Pharo backward compatibility brings multiple features to different versions of Pharo.

### Up to Pharo 6

This brings mutiple features to Pharo <= 6.

- `TestAsserter>>#assert:identicalTo:`  allows one to assert that a value is identical to another (pointer identity equivalent to the use of `==`).
- `TestAsserter>>#deny:equals:` allows one to assert that a value is not equal to another.
- `TestAsserter>>#deny:identicalTo:`  allows one to assert that a value is not identical to another.

### Up to Pharo 7

This brings mutiple features to Pharo <= 7.

- `EpMonitor class>>#disableDuring:` allows one to disable Epicea during the execution of a block.
- `Behavior>>#compiledMethodAt:ifPresent:` allows one to act if a method is present in a class.
- `Boolean>>#threeWayCompareTo:` allows one to compare two booleans. This is use for sort function. It allows on to write: `#(1 2 3 4) sort: #even ascending`.
- `TestAsserter>>#assertEmpty:` allows one to assert that a collection is empty.
- `TestAsserter>>#denyEmpty:` allows one to assert that a collection is not empty.
- `SequenceableCollection>>#bind:` extracts items from the receiving sequenceable collection and use them as argumeents of a block.

### Up to Pharo 8

This brings mutiple features to Pharo <= 8.

- `AbstractFileReference>>#ifExists:` allows one to execute a block only if a file exists.
- `AbstractFileReference>>#ifAbsent:` allows one to execute a block only if a file does not exists.
- `AbstractFileReference>>#ifExists:ifAbsent:` allows one to execute a different code if a file exist or not.

### Up to Pharo 9

This brings features to Pharo <= 9.

- `SpAbstractPresenter>>#open` and `SpAbstractPresenter>>#build` open a presenter in a window and build its widget. Pharo 10 renamed `#openWithSpec` and `#buildWithSpec` into these methods.

### Up to Pharo 10

This brings features to Pharo <= 10.

- `RBProgramNode>>#formattedCodeIn:` formats a node with the formatter of the class it is in, which `ClassDescription>>#formatter` answers from the package manifest, or `PackageManifest class>>#formatter` with the default one.
- `Behavior>>#parseTreeForSelector:` returns the parse tree of one of the methods of a class.
- `RBRefactoring>>#performChanges` performs the changes a refactoring computed, and records them so they can be undone.
- `SocketError` is the error Pharo 11 signals when a socket primitive fails.
- `EFContext>>#numberOfNewLinesAfterMethodSignatureWithMethodComment:` is accepted so that a formatter can be configured as in Pharo 11, but ignored: the formatter of Pharo 10 puts the same number of new lines after the signature of every method, which the getter answers.

### Up to Pharo 11

This brings mutiple features to Pharo <= 11.

- `Object>>#packageOrganizer` and `Behavior>>#packageOrganizer` allows to access the package organizer of a class. This replaces `RPackage default` or `RpackageOrgarizer default` or also the global variable `SystemOrganization` that are all deprecated in Pharo 12.
- `RPackageOrganizer>>#ensurePackage:` allows one to ensure that a package is created in the organizer by providing a name or a package.
- `RPackageOrganizer>>#hasPackage:` allows one to know if a package is in the organizer by providing a name or a package.
- `RPackageOrganizer>>#packageNamed:ifPresent:` allows one to execute a block with a package as parameter if the package of a certain name exists in the system.
- `Class>>#packageTag`/`Metaclass>>#packageTag` returns an instance of `RPackageTag` corresponding to the tag of the class.
- `ShiftClassBuilder>>#traits:` allows to set the trait composition of a class builder with the same API than the fluid syntax (In P12 FluidClassBuilder and ShiftClassBuilder are merged).
- `ShiftClassBuilder>>#install` installs the class a builder describes, as the fluid class builder does.
- `ShiftClassBuilder>>#tag:` allows to set the tag of a class. This will happend the tag to the category name with a dash because P11 is not able to really manipulate the tags but this should make the API compatible between P12 and P11. Note that this method should be called after #package: or #category: since it happens the tag to what is already set. 
- `CompiledMethod>>protocolName` allows one to get the protocol name of a method. Up to P11 #protocol was returning the name, but in P12 it returns the real protocol object.
- `Behavior/TraitedClass/TraitedMetaclass>>includesTrait:` allows to know if a class includes a specific trait. I also backported a speed up of this method.
- `ClassDescription >> protocolNamed:` allows one to get a Protocol object from its name.
- `Pragma>>hasArgument:` allows one to know if a pragma has a specific argument.
- `ClassDescription>>#packageName` and `ClassDescription>>#packageTagName` return the name of the package and of the package tag of a class. As in Pharo 12, the tag of a class that has none is named `Uncategorized`, where Pharo 11 names it after the package.
- `RPackage>>#tagNames` returns the names of the tags of a package, with `Uncategorized` for the tag of the classes that have none.
- `RPackageOrganizer>>#removePackage:` removes a package and its content from the system by providing a name or a package.
- `RPackage>>#ensureTag:` and `RPackage>>#hasTag:` return the tag of a package, adding it if needed, and tell whether a package has a tag, by providing a name or a tag. `Uncategorized` names the tag of the classes that have none.
- `RPackage>>#isUndefined` returns false: Pharo 12 files a class that belongs to no package in an undefined package, and before it every package is defined.
- `RBMoveClassTransformation class>>#move:toPackage:` and `RBMoveClassTransformation class>>#move:toPackage:inTag:` move a class to a package, and to a tag of it. As in Pharo 12, the package and tag must exist: Pharo 11 reads them as a category, and files the class under any package whose name begins that category. The class is given by its name or, as before Pharo 12, by itself.
- `BlockClosure>>#valueWithinMilliseconds:onTimeout:` evaluates a block, or the timeout block if it does not complete in the given number of milliseconds.
- `ReAbstractRule>>#shouldCheckMethod:` is the hook a rule answers to skip methods it does not need to check, and answers true.
- `IceWorkingCopy>>#packageNamed:ifAbsent:` returns the package of a working copy, or the result of a block when it has none by that name.
- `Variable>>#isPseudoVariable` tells whether a variable is `self`, `super` or `thisContext`, which Pharo 12 calls pseudo-variables and Pharo 11 reserved variables.
- `ClassDescription>>#whichMethodsAccess:` returns the methods of a class that access an instance variable.
- `CompiledCode class>>#basicNew:header:` creates a compiled method or block of a given size and header. Pharo 12 renamed `#newMethod:header:` into this method.
- `ShiftClassBuilder>>#slotsFromString:` and `ShiftClassBuilder>>#sharedPoolsFromString:` set the slots and the shared pools of a class builder from their names separated by spaces, as in an old style class definition.
- `Behavior>>#codeChangeAnnouncer` returns the announcer of the code changes. In Pharo 12 it replaces `SystemAnnouncer uniqueInstance`.
- `SystemAnnouncer>>#delayAnnouncementsAfter:` executes a block and announces at once all the announcements made during its execution.
- `AdditionalMethodState class>>#propertiesToPersist` returns the method properties that Pharo 12 copies from the old version of a method to the new one when it is recompiled. It is empty since older versions keep no property.
- `OpalCompiler>>#permitUndeclared:` tells the compiler to accept undeclared variables, which Pharo 14 refuses by default. Older versions always accept them, so it does nothing.
- Alias `RBRenameClassRefactoring`, `RBRenameMethodRefactoring`, `RBRemoveClassRefactoring` and `RBRemoveInstanceVariableRefactoring` into `ReRenameClassRefactoring`, `ReRenameMethodRefactoring`, `ReRemoveClassRefactoring` and `ReRemoveInstanceVariableRefactoring`.


### Up to Pharo 12

This brings features to Pharo <= 12.

- `String>>#withPlatformLineEndings` allows to replace the line returns of a String by the ones used by the current platform.
- `SpTActionContainer>>e#nsureInternalActions` allows to stay compatible with the rename of `#ensureActionGroup`.
- `Color class>>#R:G:B:`, `Color class>>#R:G:B:A:`, `Color>>#contrast:`, `Color>>#isContrastCompliantForISO92413:`, `Color>>#isContrastCompliantForWCAG2AA:`, `Color>>#isContrastCompliantForWCAG2AAA:`, `Color>>#relativeLuminance` : Those methods are conveniance methods introduced on Color in Pharo 13.
- `Class>>#undeclaredRegistry` returns the registry of the undeclared variables. In Pharo 13 it replaces the global `Undeclared`.
- `OpalCompiler>>#compiledBlockClass:` gives the compiler the class of the compiled blocks, which Pharo 13 looks up in the environment of the compiler unless it is given one, for example when compiling against Ring classes. Older versions always use `CompiledBlock`, so it does nothing.
- Alias `RBPullUpInstanceVariableRefactoring` into `RePullUpInstanceVariableRefactoring`.
- Alias `RBParser`, `RBScanner`, `RBParseTreeRewriter` and `RBBlockReplaceRule` into `OCParser`, `OCScanner`, `OCParseTreeRewriter` and `OCBlockReplaceRule`, their names since Pharo 13.

### Up to Pharo 13

This brings features to Pharo <= 13.

- `ZnCharacterEncoder>>#numberOfCharactersFrom:` allows to know the number of characters represented by a byte array.
- `ZnCharacterEncoder>>#forwardOnStream:` allows to skip one character in a binary stream depending on the encodage.
- `Object>>#threeWayCompareTo:` allows to compare any entity even if they do not override the method.
- `Context>>temporaryVariableNames` allows to get the name of temporaries in the context (was `#tempNames` before).
- `Context>>stackTraceString`, `Context>>printStackTraceOn:`, and `Context>>withSendersDo:` provide Pharo 14 stack traversal and printing through the bottom context.
- `ClassDescription>>#methodInstaller` returns an `OCMethodInstaller` installing compiled methods in a class with `#protocol:` and `#install:into:compiler:`, the API of Pharo 14 that replaces `#addAndClassifySelector:withMethod:inProtocol:`. Unlike in Pharo 14, it never writes the source code in the changes file, so `#logged:` has no effect.
- Alias `RBRefactoryChangeManager` into `ReChangeManager`.
- Alias `IceBranchAlreadyExistsError` into `IceBranchAlreadyExists`.

### Up to Pharo 14

This brings features to Pharo <= 14.

- `Object>>#traceNewLine`, `Object>>#traceNewLine:`, `Object>>#newLineTrace`, `Object>>#newLineTrace:` and `Object>>#traceNewLineTab:` are the Pharo 15 transcript tracing API that does not depend on the internal line ending of Pharo. They replace `#traceCr`, `#traceCr:`, `#crTrace`, `#crTrace:` and `#traceCrTab:` that are deprecated in Pharo 15.
- `RGVariable>>#isSelfVariable`, `RGVariable>>#isSelfOrSuperVariable`, `RGVariable>>#isThisContextVariable` and `RGVariable>>#isThisProcessVariable` are sent by the compiler of Pharo 14 to the variables it binds, so they are needed to compile methods against Ring classes.

## Version management 

This project use semantic versioning to define the releases. This means that each stable release of the project will be assigned a version number of the form `vX.Y.Z`. 

- **X** defines the major version number
- **Y** defines the minor version number 
- **Z** defines the patch version number

When a release contains only bug fixes, the patch number increases. When the release contains new features that are backward compatible, the minor version increases. When the release contains breaking changes, the major version increases. 

Thus, it should be safe to depend on a fixed major version and moving minor version of this project.

Two tags follow the releases: `vX.Y.x` is the latest release of `X.Y`, and `vX.x.x` the latest release of `X`. The `Floating tags` workflow moves them when a release is published.

## Smalltalk versions compatibility

| Version 	| Compatible Pharo versions 		|
|-------------	|---------------------------		|
| 1.x.x       	| Pharo 61, 70, 80, 90, 10, 11, 12, 13, 14	|

## Contact

If you have any questions or problems do not hesitate to open an issue or contact cyril (a) ferlicot.fr
