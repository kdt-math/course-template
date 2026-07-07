# Course Template

A reusable LaTeX course repository template for organizing and building community college mathematics course materials.

The template supports:

- a syllabus and course schedule
- student guided notes
- teaching copies for live annotation
- completed handwritten lecture notes
- homework and solutions
- exams and solutions
- labs or projects and solutions
- shared course metadata and LaTeX formatting
- centralized build and output directories

## Repository Structure

```text
.
├── assets/
│   ├── branding/
│   └── figures/
│
├── config/
│   ├── build-targets.txt
│   └── course.tex
│
├── course-info/
│   ├── figures/
│   └── syllabus.tex
│
├── exams/
│   ├── figures/
│   └── exam-01.tex
│
├── guided-notes/
│   ├── figures/
│   ├── filled/
│   ├── student/
│   │   ├── main.tex
│   │   └── lectures/
│   └── teaching/
│       ├── main.tex
│       └── lectures/
│
├── homework/
│   ├── figures/
│   └── homework-01.tex
│
├── labs-projects/
│   ├── figures/
│   └── lab-01.tex
│
├── scripts/
│   ├── build.sh
│   ├── build-all.sh
│   ├── clean-all.sh
│   └── clean-aux.sh
│
├── solutions/
│   ├── exams/
│   ├── homework/
│   └── labs-projects/
│
├── tex/
│   ├── course-style.sty
│   ├── environments.tex
│   └── macros.tex
│
├── .gitignore
├── .latexmkrc
└── README.md
```

The `build/` and `output/` directories are generated automatically and are not tracked by Git.

## Course Configuration

Course-wide metadata is defined in:

```text
config/course.tex
```

For example:

```latex
\newcommand{\CourseTitle}{Course Title}
\newcommand{\CourseNumber}{MATH 000}
\newcommand{\Term}{Semester Year}
\newcommand{\InstructorName}{Instructor Name}
\newcommand{\Institution}{Institution Name}
```

Documents throughout the repository use these commands so course information can be updated from one location.

## Guided Notes

Guided notes use separate student and teaching source files.

```text
guided-notes/student/
guided-notes/teaching/
```

The two versions should follow the same lecture structure, terminology, and numbering, but they may use different page layouts.

### Student Notes

Student notes are designed as handouts or student annotation documents.

```text
guided-notes/student/lectures/lecture-01.tex
```

They may contain fill-in blanks, exercises, and moderate writing space.

### Teaching Notes

Teaching notes are designed for live classroom annotation in an application such as Goodnotes or Notability.

```text
guided-notes/teaching/lectures/lecture-01.tex
```

They may use larger text, additional whitespace, and intentional page breaks so that individual examples or discussions have a clean annotation surface.

Student and teaching lecture files should use matching lecture and example numbering whenever possible.

### Filled Notes

Completed handwritten lecture notes may be exported to:

```text
guided-notes/filled/
```

For example:

```text
guided-notes/filled/lecture-01-filled.pdf
```

These PDFs are treated as local teaching artifacts and are ignored by Git by default.

## Homework, Exams, and Labs

Homework, exams, and labs or projects use a single source of truth for both the student handout and the solution copy.

For example:

```text
homework/homework-01.tex
```

contains both problems and solution environments.

A thin solution wrapper such as:

```text
solutions/homework/homework-01-solutions.tex
```

enables solutions and loads the original homework source.

This prevents problem statements from being duplicated between handouts and solution files.

The same convention is used for exams and applicable labs or projects.

## Shared LaTeX Files

Shared LaTeX configuration is stored in:

```text
tex/
```

The main files are:

```text
tex/course-style.sty
tex/macros.tex
tex/environments.tex
```

`course-style.sty` loads the common course configuration and shared LaTeX tools.

`macros.tex` contains reusable mathematical and course commands.

`environments.tex` defines shared environments such as definitions, examples, exercises, problems, and solutions.

Document-specific visual formatting can be developed separately while continuing to use the shared course infrastructure.

## Building Documents

Build a single document with:

```bash
./scripts/build.sh path/to/document.tex
```

Examples:

```bash
./scripts/build.sh course-info/syllabus.tex
./scripts/build.sh guided-notes/student/lectures/lecture-01.tex
./scripts/build.sh guided-notes/teaching/lectures/lecture-01.tex
./scripts/build.sh homework/homework-01.tex
./scripts/build.sh solutions/homework/homework-01-solutions.tex
```

Auxiliary files are written under:

```text
build/
```

Final PDFs are written under:

```text
output/
```

The directory structure of the source document is preserved in the generated output.

## Building All Documents

Run:

```bash
./scripts/build-all.sh
```

Build patterns are defined in:

```text
config/build-targets.txt
```

Patterns allow new lectures, homework assignments, exams, and similar documents to be included automatically without editing the build list for every new file.

## Cleaning Generated Files

Remove auxiliary build files while keeping generated PDFs:

```bash
./scripts/clean-aux.sh
```

Remove both auxiliary files and generated PDFs:

```bash
./scripts/clean-all.sh
```

These scripts do not remove source files or completed notes stored in `guided-notes/filled/`.

## Template Workflow

A typical course setup is:

1. Create a new repository from this template.
2. Update `config/course.tex`.
3. Replace the example course materials with the new course content.
4. Add lectures and assignments using the existing naming conventions.
5. Build individual documents during development.
6. Run `build-all.sh` when a complete course build is needed.

Typical naming conventions are:

```text
lecture-01.tex
lecture-02.tex

homework-01.tex
homework-02.tex

exam-01.tex
exam-02.tex

lab-01.tex
project-01.tex
```

Zero-padded numbering is used to preserve natural file ordering.
