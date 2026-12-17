# Parcel A-scale: a scale from `ℶ_ω`

Read `common.md` first. File: `lean/TopologyByExample/Wip/DiscretelyLindelofScale.lean`.

## Target

```lean
theorem nonempty_scaleData (heub : EubTheorem) : Nonempty ScaleData
```

`EubTheorem` and `ScaleData` are defined in `DiscretelyLindelofDefs.lean`. Parcel A-eub proves
`EubTheorem` in parallel; **use it only through the hypothesis `heub`**.

## Proof

`research.md`, Part B′, steps (A1), (A2), (A4), (A5), (A6). Take `μ = ℶ_ω` (`Cardinal.beth ω`),
`λₙ = Order.succ (ℶ_ n)` and `lam = Order.succ μ`. The facts you need:

- `λₙ` is regular (`Cardinal.isRegular_succ`), strictly increasing, and `λₙ < μ`.
- `lam` is regular, and `2 ^ ℵ₀ = ℶ_1 < ℶ_ω < lam`.
- `ℶ_ω` is a strong limit (`Cardinal.isStrongLimit_beth`). Hence `σ ^ ℵ₀ < ℶ_ω` for `σ < ℶ_ω`.

Steps:

- (A1) Directedness: at most `μ` functions in `∏ λₙ` have a strict `<*` bound in `∏ λₙ`.
- (A2) A strictly `<*`-increasing sequence `f α ∈ ∏ λₙ`, `α < lam.ord`, by transfinite recursion
  (choice of a bound at each step; junk values beyond `lam.ord` are harmless).
- (A3) Apply `heub` to get an eub `h`. Replace it by `min h λₙ`, so `h n ≤ (λₙ).ord`.
- (A4) For every `σ < μ`, `{n | (h n).cof ≤ σ}` is finite. This is the counting argument with the
  cofinal sets `eₙ` and the pigeonhole principle on `lam`.
- (A5) A subsequence `nᵢ` with `κᵢ = (h nᵢ).cof` strictly increasing and `ℵ₀ < κ₀`. Each `κᵢ` is
  regular because `h nᵢ` is a limit ordinal of uncountable cofinality (find Mathlib's current name
  for "the cofinality of an ordinal is regular"). `⨆ κᵢ ≤ μ < lam`.
- (A6) Transfer the scale to `∏ κᵢ` through fundamental sequences `Eᵢ`, as in `research.md`. Find
  Mathlib's current fundamental-sequence API (formerly `Ordinal.IsFundamentalSequence`), or build
  the strictly increasing cofinal map from `Ordinal.cof` directly.

You own every lemma used only here (directedness, beth facts, the cofinality counting, the
transfer).
