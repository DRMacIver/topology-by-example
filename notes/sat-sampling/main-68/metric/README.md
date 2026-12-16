# Metrizable assignments

The 297 lines after the header of rows.csv are numbered from zero, in the
order of the original enumeration. They are the metrizable assignments
remaining after projecting the restricted theory onto the 68 main properties
and removing the already witnessed rows from the sampling experiment.
The row numbers stay fixed as new facts are added.

Start with the ten separable completely metrizable assignments. Rows 232 and
233 need a disconnected space, so add a point by disjoint sum to the complete
rationally branching tree or the countable metric hedgehog. For 295 and 296
wedge those spaces with the comb instead. For 239 and 241 wedge the closed
topologist's sine curve with the tree or the real line. These choices use
the factors to control σ-compactness and local compactness independently
of the desired failure of connectedness, local connectedness or path connectedness.

For 237 and 238 take subspaces of the square of a pseudo-arc, retaining
enough horizontal copies to avoid every countable set. For 240 and 242 use
a comb made from copies of a connected compact metric space with a countable
dispersion set and no nonconstant paths. The other parcels include a search
over sums and wedges and an investigation of the dispersion-point cases
243–250.

For category in a wedge, the images of meagre summands are meagre by embedding.
Conversely a summand minus the gluing point embeds openly, so if the wedge
is meagre this punctured summand is meagre. Adding a closed nonisolated point
preserves meagreness. This lets us control category even for incomplete spaces.

Run `uv run python notes/sat-sampling/main-68/metric/replay.py` to check the
ledger. A witness is a named example or a recipe evaluated by the checked
transfer rules. An exclusion cites the theorem that prompted a SAT refutation
using the full unconditional theory. Blank entries remain unresolved. The
first replay checked 175 examples and 21 impossibilities.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.

A useful exclusion is local connectedness plus a countable dispersion set
without isolated points. Every nonempty open set contains a nonempty open
connected subset, which cannot be a singleton. Hence it meets the dispersion
set, proving separability.
