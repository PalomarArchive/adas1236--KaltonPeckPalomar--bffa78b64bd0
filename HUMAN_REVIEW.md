# Human review checklist

This file gathers every fact that cannot safely be inferred from the repositories. Proposed values
are already present in `formalization.yaml`; check an item only after confirming it, and edit the
metadata and README whenever the approved value differs.

## Identity and authorization

- [ ] Confirm the formalization author list. Proposed: `Avik Das`. If different, edit
  `project.authors` and the Lean file headers.
- [ ] Confirm the responsible wrapper maintainer list. Proposed: `Avik Das`. If different, edit
  `project.responsible_maintainers`.
- [ ] Confirm that the submitter is a responsible author or maintainer of the substantive
  `adas1236/KaltonPeck` formalization, or paste a short approval statement or public link from one.
  This is distinct from write access to the wrapper.

## Source and provenance

- [ ] Approve the public manuscript title. Current source text says
  `Preliminary Kalton--Peck (for your eyes only)`. Replace it in `formalization.yaml` and README if
  this is not the publication title.
- [ ] Confirm the manuscript authors' publication names. Current text says
  `V. Ferenczi and Ch. Rosendal`.
- [ ] Confirm `relationship: formalizes` is accurate. Otherwise choose `adapts` or
  `independently-proves` and explain the choice in the source note.
- [ ] Confirm source-author contact or endorsement. Proposed conservative value:
  `author_endorsement: not-contacted`.
- [ ] Confirm that linking to the commit-pinned public `paper.tex` is acceptable.

## Mathematical description

- [ ] Approve the registry abstract in `project.description` and all three plain-language theorem
  descriptions in README.
- [ ] Confirm that `RealKaltonPeckPresentation` is an acceptable faithful representation of the
  real Kalton--Peck space for these claims.
- [ ] Confirm that the descriptions of strong symplectic forms, Fredholmness, hyperplanes, and
  complex structures are accurate.
- [ ] Approve arXiv category `math.FA` and MSC2020 codes `46B03`, `46B20`, and `47A53`.
- [ ] Confirm the listed gaps and limitations, including that the selected declarations do not
  themselves state non-isomorphism to hyperplanes and that novelty is recorded as unknown.

## Automation and review

- [ ] Confirm which AI models helped with the manuscript and which helped with Lean. Current
  evidence mentions ChatGPT 5.5 / GPT-5.5 Pro for the manuscript and agent-assisted formalization;
  metadata provisionally lists `GPT-5` and `GPT-5.5 Pro`.
- [ ] Confirm the proposed `agent` automation method, `OpenAI Codex` framework, tool setup, and any
  material manual work that should be added.
- [ ] Confirm the review status. Proposed: `agent-reviewed`; no human peer review is claimed.
- [ ] Add human reviewers only if they performed a distinct review and consent to being named.
- [ ] Confirm whether the manuscript acknowledgements should be repeated in wrapper metadata.

## Repository and submission

- [ ] Confirm the final public wrapper repository identifier in `owner/name` form and add the
  corresponding link to README.
- [ ] Confirm that substantive SHA `f4d2ef05b138c20e41eb2027a9565331895f879e` is the intended
  submission pin and remains pushed and publicly fetchable.
- [x] Confirm that there are no Git submodules, Git LFS pointers, symlinks used for selected files,
  or committed build artifacts. Mechanically checked in both local repositories on 2026-08-21.
- [x] Confirm that `formalization.yaml` and README contain no unresolved submission placeholders.
  Mechanically searched on 2026-08-21.
- [ ] Review the exact three-declaration Comparator list and the submission preview.
- [x] Read the current submission-service `llms.txt` before the first service request.
- [ ] Decide separately whether to register after review, understanding that registration creates
  permanent public preservation and history. Repository preparation does not authorize an agent to
  register on the submitter's behalf.
