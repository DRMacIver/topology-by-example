import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.2.18 (Dini's theorem). If `X` is a compact space and `f : ℕ → X → ℝ` is a sequence of
continuous real-valued functions which is pointwise nondecreasing, and `g : X → ℝ` is the pointwise
limit of this sequence, then the sequence converges to `g` uniformly on `X`.
Indices start at `0`, following the glossary convention for sequences. -/
theorem isUniformLimit_of_monotone_of_tendsto_of_isCompactSpace
    {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X)
    (f : ℕ → X → ℝ) (hf : ∀ i, Continuous (f i))
    (hmono : ∀ i x, f i x ≤ f (i + 1) x)
    (g : X → ℝ) (hgc : Continuous g) (hg : ∀ x, Filter.Tendsto (fun i => f i x) Filter.atTop (𝓝 (g x))) :
    IsUniformLimit f g := by
  -- For fixed `ε > 0`, the sets `U i = {x | g x - ε < f i x}` are open (continuity of `g` and `f i`),
  -- increase with `i` (monotonicity of `f`), and cover `X` (pointwise convergence). Compactness
  -- gives one `k` with `U k = X`, and then the bound holds from `k` on.
  unfold IsUniformLimit
  intro ε hε
  have hcu : IsCompact (Set.univ : Set X) := @isCompact_univ X _ hX.2
  have hmon : ∀ x, Monotone (fun i => f i x) := fun x => monotone_nat_of_le_succ (fun i => hmono i x)
  let U : ℕ → Set X := fun i => {x | g x - ε < f i x}
  have hUo : ∀ i, IsOpen (U i) := fun i => isOpen_lt (hgc.sub continuous_const) (hf i)
  have hUm : Monotone U := by
    intro i j hij x hx
    exact lt_of_lt_of_le hx (hmon x hij)
  have hcov : (Set.univ : Set X) ⊆ ⋃ i, U i := by
    intro x _
    have hev : ∀ᶠ i in Filter.atTop, f i x ∈ Set.Ioi (g x - ε) :=
      (hg x).eventually (Ioi_mem_nhds (show g x - ε < g x by linarith))
    obtain ⟨i, hi⟩ := hev.exists
    exact Set.mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨k, hk⟩ := hcu.elim_directed_cover U hUo hcov hUm.directed_le
  refine ⟨k, fun x i hi => ?_⟩
  have h1 : g x - ε < f k x := hk (Set.mem_univ x)
  have h2 : f i x ≤ g x :=
    ge_of_tendsto (hg x) (Filter.eventually_atTop.2 ⟨i, fun j hj => hmon x hj⟩)
  have h3 : f k x ≤ f i x := hmon x hi
  rw [abs_lt]
  constructor <;> linarith

end Engelking
