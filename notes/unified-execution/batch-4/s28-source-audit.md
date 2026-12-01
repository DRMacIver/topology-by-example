# C2 source and prerequisite audit

## S28: exact realcompactification

The complete primary paper by Petr Simon, “A note on Rudin's example of Dowker
space”, Commentationes Mathematicae Universitatis Carolinae 12 (1971), 825–834,
has been read, with all mathematical pages inspected visually. Rudin's §IV,
pp. 184–186, has also been reread visually.

There is a genuine source distinction. Simon p. 826 starts the coordinate
bounds at the least ordinal whose cofinality exceeds the continuum, and then
uses successive larger regular bounds. C1 instead formalizes Rudin's original
bounds omega_(n+1). Simon's Theorem 3 therefore cannot be quoted as a literal
identification of the C1 type without transferring its proof. The pinned
pi-Base S000208 definition uses the original bounds, cites Rudin §IV.4, and
matches the intended unrestricted uncountable-cofinality carrier exactly.

Rudin §IV.4 states that dropping the per-point finite uniform cofinality bound
produces the realcompactification. Its argument has three parts: density of the
original space, extension of all continuous real functions using Lemma 5, and
realcompactness of the larger space. It additionally constructs disjoint open
refinements, establishing paracompactness. Simon Theorems 2–3 give a direct
zero-set-filter argument for realcompactness and the identification, avoiding
any inference that paracompactness alone implies realcompactness.

The existing C1 theorem `RudinDowker.exists_pair_free_cone` already proves the
full Lemma 5 input for local constancy of a real-valued function below any
endpoint with uncountable coordinate cofinalities. The carrier, ordinal bounds,
small coordinate types, and this chain theorem were reused. The generic
`RealcompactSpace` definition is the closedness of the real evaluation
embedding; the generic Hewitt evaluation-closure model and C-extension identification
criterion are now proved in this parcel.

The completed package proves the explicit embedding, density, real-valued
extension, realcompactness and the actual homeomorphism with the closure of the
original real evaluation map. Its property profile includes the genuine
open-refinement theorem; it does not substitute a space with matching values.
Simon's larger starting-bound variant remains distinguished as source evidence,
not silently treated as the same carrier.

## Subsequent packages retained

- S05/T11: Bing's actual Example H and Theorems 3, 10, 12, including the old
  terminology's precise translation and a reusable collectionwise-normal API.
- Remaining T07: Stone's arbitrary-uncountable-index power theorem, the factor
  consequence for normal products, and the metric-product criterion. Existing
  cylinder and omega-one covering theory is credited and were reused.
- T12: Heath–Michael's finite-initial-product criterion and Sorgenfrey power
  theorem. Perfectness here means every closed set is G-delta; it does not
  assert normality.

These primary texts will each be audited before their dependent constructions.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
