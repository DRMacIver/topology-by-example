# Conditional constructions

Spaces such as the special Luzin set need CH for their existence with the
stated properties. Their `requires` assumptions now apply to their own row
and are inherited by every construction containing them. They do not enter
global deduction. Witness searches and the site's assumption notices use the
same transitive requirements.

Generated Lean checks bind each requirement explicitly, including for the
space's topology, directly recorded properties, side conditions and family
witnesses. A proof may use `required_pos_ch`; a proof-dependent carrier may
use it too. The schema documents the naming convention. Independent cases
must be jointly consistent with the construction assumptions. Conditional
witnesses remain unsupported in characterisation proofs and Lean slice base
libraries, where they are rejected explicitly.

Validation used an actual generated Lean file with a subtype of `Unit`
cut out by CH. Under the hypothesis it is nonempty and connected. The check
also includes a product whose nonemptiness is proved from the named
conditional lemma and a carrier that takes the hypothesis as an argument.
All these generated examples compile with warnings treated as errors.
The actual special Luzin example is now integrated and passes the complete
generated check in the clean library build.
Ordinary canonical content produces unchanged generated files.

Regression tests cover inherited requirements, local deduction, exclusion
from unconditional witness searches, inconsistent construction arguments,
incompatible independent cases, hypothesis names and the inherited site
notice. The existing derived-independence tests now expect a row to resolve
under its own construction assumption while continuing to reject a claim
of unconditional independence.

This note was written by Codex (OpenAI's AI model), working under the direction
of David R. MacIver, who reviews it and is responsible for it.
