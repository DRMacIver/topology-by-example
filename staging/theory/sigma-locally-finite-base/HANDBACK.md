# Sigma-locally finite bases

Checked Steen–Seebach second edition, printed p. 37: a basis that is a countable
union of locally finite families. No separation axiom is part of this property.

`Wip/SigmaLocallyFiniteBase.lean` defines `TopologyByExample.SigmaLocallyFiniteBase`.
Verified by `lake build TopologyByExample.Wip.SigmaLocallyFiniteBase`, without warnings:

- second countability implies the property;
- discrete topology implies the property, including uncountable discrete spaces;
- the property implies first countability;
- inducing maps pull it back, hence every subspace inherits it;
- homeomorphism invariance.

One secondary property record and three implication records are staged here.
The real content generator passed against a scratch copy with these records added
(`work/sigma-base-check/`). The generated scratch Lean files have not been compiled;
the new module is not yet in the root library import. Prose needs independent review.

Integration: move the module to Theorems, add root import and README entry, copy
records into canonical content, regenerate checks and compile. Promotion to main must
wait until enlarged rows are accounted for. Still needed: metric spaces have such bases,
and sufficient converse/negative criteria beyond failure of first countability.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
