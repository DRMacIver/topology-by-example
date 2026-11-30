# Parcel T2: transfer theorems for products with an indiscrete factor, and for the factors of a product

Brief for one agent. Size: **small–medium**. Depends on: the property phase being integrated. Starts at
once. Parcel S4 (the double pointed cocountable space, the odd–even topology) uses it; batch 2's products
(deleted integer topology, double pointed reals, about 17 products) will too.

Read: `content/README.md` ("Theorems", `kind: transfer`, "Side conditions"); the existing product transfer
records (`content/theorems/product-*.md`) and `lean/TopologyByExample/Operators/Product.lean`;
`notes/grid-completion/batch-1/research.md` §2 items 8–9.

## Lean

`lean/TopologyByExample/Wip/ProductTransfers.lean` (module `TopologyByExample.Wip.ProductTransfers`; header
and AI disclosure as CLAUDE.md requires), destined for `Operators/Product.lean`. Build with
`cd lean && lake build TopologyByExample.Wip.ProductTransfers`: clean, no `sorry`, standard axioms.

## The theorems (you own all of these)

**A. Second factor indiscrete.** Let `Y` be indiscrete (`IndiscreteTopology Y`). The open sets of `X × Y`
are exactly the `U ×ˢ univ` with `U` open in `X` (prove this once; everything below follows from it or from
`SeparationQuotient`). Then:

| clause (operator `product`) | condition | Lean shape |
|---|---|---|
| `arg2.indiscrete ∧ ~arg2.subsingleton ⇒ result.limit-point-compact` | `arg1.nonempty` not needed: check | every point (x, y) has a twin (x, y') ≠ (x, y) in all its neighbourhoods, so every nonempty set has an accumulation point |
| `arg2.indiscrete ⇒ (result.extremally-disconnected ⇔ arg1.extremally-disconnected)` | `arg2.nonempty` | closures and interiors are products with `univ` |
| `arg2.indiscrete ⇒ (result.countably-paracompact ⇔ arg1.countably-paracompact)` | `arg2.nonempty` | covers correspond |
| `arg2.indiscrete ⇒ (result.lindelof ⇔ arg1.lindelof)` | `arg2.nonempty` | covers correspond (or: product with a compact factor) |
| `arg2.indiscrete ⇒ (result.second-category ⇔ arg1.second-category)` | `arg2.nonempty` | nowhere dense sets correspond to `N ×ˢ univ` |

State each as one or two `kind: transfer` records with explicit `clauses` (each clause a disjunction of
`[~]argN.<p>` / `[~]result.<p>` literals; the shape is in `content/README.md`). If a general statement is
cleaner (for every property invariant under `SeparationQuotient`, X × Y and X have the same Kolmogorov
quotient when Y is indiscrete and nonempty), prove the general lemma and derive these from it; the
property phase has `SeparationQuotient` lemmas for functionally Hausdorff and semiregular to build on.

**B. Factors of a product.** For nonempty factors, a separable, first countable or second countable product
has the property in each factor (the projections are continuous, open and surjective). Six clauses, as the
existing `product-normal-first-factor` / `-second-factor` records are written (conditions `arg2.nonempty`,
resp. `arg1.nonempty`). Also, if not yet present: `result.discrete ⇒ arg1.discrete` (`arg2.nonempty`) and
symmetrically (a factor embeds as a subspace).

Check each clause on the empty factor and on the one-point factor before stating it.

## Content records

Write the transfer records in `content/theorems/` (new files only), `status: lean`, with prose proofs. Do
not run the generators. `uv run python -m topology_by_example.content check` must pass apart from the stale
generated Lean check.

Before writing, confirm with the package that the clauses do what batch 1 needs: with them, the rows
`product(discrete-naturals, indiscrete-pair)` and `product(<a cocountable member>, indiscrete-pair)` are
fully determined (`uv run python -m topology_by_example.remaining --construction "product(discrete-naturals, indiscrete-pair)"`
shows the first; the second needs parcel S4's member).

## Done when

The Wip file builds clean; `content check` passes as above; hand back record id → declaration. Commit your
new files to `main` as a checkpoint, with the session's trailer.
