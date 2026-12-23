# Brief: settling the fourteen properties in the established models

## Goal
Thirteen topological properties of a ZFC universe have exact set-theoretic translations, and 93 of their
101 possible combinations are realised. We now extend the list by the individual set-theoretic principles
that decide the fourteen further properties L N K T A B J V I Hp F Mp Al Tr
(table in `notes/forcing/universe-properties.md`, section "Fourteen properties without a known translation").
This stage is mathematics, not Lean. For your properties:

1. Settle the value in EVERY library model (1, 2, 3, 4, 5a, 5b, 6, 6b, 7a, 7b, 8, 9, 9a-9e, 10, 11, 11a, 12, 13, 13a,
   A, A1, B, B1). Fill every blank in the table and re-derive each asterisked value.
2. For each value, isolate the weakest natural set-theoretic hypothesis H that you can prove decides it (H => P or
   H => not P in ZFC). These hypotheses are the main product: candidates for the working list.
   Look for exact equivalences P <=> H; next best is a pair H+ => P, H- => not P with as small a gap as possible.
3. Then say what your hypotheses give over the 101 rows (sixteen cells, `notes/forcing/universe-combinations.md`):
   which rows decide P in ZFC, and in which both values remain possible.
4. Nothing is a candidate for the open-problem list until there has been a concerted effort to resolve it. That
   means several substantially different attempts at a proof and at a counterexample or model, by more than one
   worker, with the point where each fails written down, and a literature search. A published open question needs
   this too. An unsuccessful first pass leaves an item as unfinished work. For it, say precisely what is missing
   and what you tried, and what you would try next.

## Models
`notes/forcing/universe-combinations.md`, `notes/forcing/topological-extremes.md`,
`src/topology_by_example/forcing_discovery.py` (search `ForcingModelSpec`) and `lean/TopologyByExample/Forcing/`.
Read the construction, not only the name: the ground model (L, CH only, a model of MA, ...) matters.

## Working list of principles (each separate)
Already exact, among the thirteen: CH; 2^aleph1 > c; s, b, d, cov(M), non(M) versus aleph1; t > aleph1;
uncountable Q-set; Borel conjecture; MA(aleph1); Souslin tree; partition of [0,1] into aleph1 closed sets.
New: diamond; diamond for stationary systems; t = c; MA(sigma-centred); c = aleph2; OCA; PFA; NSV tower;
sigma-centred NSV tower; the two-column principle; Miller reaping; Miller grouping; Miller approximation;
Laver small hitting (`SmallHitting`).
Lean definitions: `Theorems/MillerProductPrinciples.lean`, `Theorems/HittingPrinciples.lean`,
`Theorems/Consolidated/GeneralLayer025.lean`, `Theorems/CompactHausdorffBatch13WatsonFleissner.lean`,
`Axioms/`, `Axioms/Independence/` (all under `lean/TopologyByExample/`).

EXPECTED, not verified (check before use):
- Miller reaping is r = aleph1, and Miller grouping is g > aleph1. Together they give u < g and c = aleph2.
- MA(sigma-centred) is t = c (Bell; Malliaris-Shelah).
- L holds with MA(aleph1) false after forcing with a coherent Souslin tree over MA_{aleph1}(S).
VERIFIED: Model 8 has OCA only for sets of size at most aleph1. Full OCA is certified only in Model 12.
CH refutes Tr (`OpenProblems/Resolved/RemainderNontrivialUnderCH.lean`).

## Rules
- Write a full informal proof for each claim, or cite the publication with theorem number. Say for each citation
  whether you read the theorem or know it only from memory or an abstract. Mark every claim PROVED HERE,
  PUBLISHED (read), PUBLISHED (not read), LEAN (give the declaration and check that it states this), or GUESS.
- Never infer a value because a model is "like" another. Never claim that something is new or open without saying
  what search supports it. Do not copy text from references, and do not write local names of files in `references/`.
- Search the library first: many implications are already in `content/theorems/` and `lean/TopologyByExample/`.
- Do not edit tracked files, run git commands that change state, or run lake build, lake lint or pytest.
  Write only to your own file `<parcel>.md`, saving as you go so that you can be resumed.
- Large cardinal axioms that are widely used in set theory are legitimate hypotheses for a model. State them, and
  do without them only where that is easy. A value or row counts as realised only when the axiom is formalised in
  Lean and the forcing model is constructed there from the large cardinal. Until then a result that uses the axiom
  is a lead. The library has this for PFA from a supercompact (Model 12), and not for PFA(S)[S].

## Report format
A table (property x model: value, hypothesis used, status label); one section per hypothesis with its statement and
proof; the ZFC implications found, as rules `A, ~B => C`; and the open values with what is missing.
Your final message: at most 40 lines, giving the hypotheses, the values filled, the rules and the open values.

This brief was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
