# Parcel C-3: the Franklin–Rajagopalan family and Vaughan's space

Brief for one agent. Size: **medium**. Depends on: T-D (product of scattered spaces), T-P (the
countably-compact-plus-isolated theorem). Start with scatteredness.

Read: research §5.3 rows for these spaces; `content/spaces/franklin-rajagopalan-*/index.md`,
`content/spaces/vaughan-space/index.md` and results; Lean `Spaces/FranklinRajagopalan*.lean`,
`Spaces/VaughanSpace.lean`; the existing independent values of countable compactness on the initial part
(`content/spaces/franklin-rajagopalan-initial/countably-compact.md` and its Lean cases), which the two
independent cells below compose with.

## Lean file

`lean/TopologyByExample/Wip/GridCellsFranklinRajagopalan.lean`.

## The facts

| space | facts |
|---|---|
| Franklin–Rajagopalan space | scattered (ℕ isolated; the other points form a copy of the well order τ: **medium**) |
| initial part X₁ | scattered (subspace of the above, or the same argument); countably paracompact (general theorem: X₁'s non-isolated part is a closed copy of ω₁; **medium**); **limit point compact: independent** (𝔱 = ℵ₁: countably compact; 𝔱 > ℵ₁: not countably compact and T₁); **pseudocompact: independent** (𝔱 = ℵ₁: countably compact; 𝔱 > ℵ₁: not limit point compact and normal) |
| the space with a point at infinity | scattered; **not semiregular** (research §5.3: every regular open set containing ∞ contains the tower points x_β for large β; **medium**, [own] argument, check it carefully first) |
| the plank X × X* | scattered (product of two scattered spaces: X, and X* by the one-point-compactification transfer or directly) |
| Vaughan's space | not ccc (uncountably many isolated points); scattered (a point of least rank in a subset is isolated in it: **medium**) |

The sums and the power get their values from the constructions.

## Done when

As C-1, plus the four Lean declarations for the independent cases in the shape the content needs
(`<axiom statement> → P X` and `<negation> → ¬ P X`), mirroring the existing cases of countable
compactness.
