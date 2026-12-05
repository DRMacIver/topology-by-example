import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-! Auxiliary facts. A discrete space is extremally disconnected, since every set is clopen. The
product `ℕ → E` over a discrete `E` with two distinct points `a ≠ b` is not extremally
disconnected: the sets `cylA a b n` (the points that take value `a` at `n` and `b` below `n`)
are open, pairwise disjoint for distinct `n`, and the constant `b` sequence is a limit of
points from the even-indexed and from the odd-indexed families. -/

/-- A discrete space is extremally disconnected. -/
private theorem isExtremallyDisconnected_of_discrete {E : Type*} [TopologicalSpace E]
    [DiscreteTopology E] : IsExtremallyDisconnected E :=
  ⟨inferInstance, ⟨fun U _ => by rw [(isClosed_discrete _).closure_eq]; exact isOpen_discrete _⟩⟩

/-- The points `x` with `x n = a` and `x k = b` for `k < n`. -/
private def cylA {E : Type*} (a b : E) (n : ℕ) : Set (ℕ → E) :=
  Set.pi (Set.Iic n) (fun k => {if k = n then a else b})

private theorem cylA_isOpen {E : Type*} [TopologicalSpace E] [DiscreteTopology E] (a b : E) (n : ℕ) :
    IsOpen (cylA a b n) :=
  isOpen_set_pi (Set.finite_Iic n) (fun _ _ => isOpen_discrete _)

private theorem mem_cylA {E : Type*} (a b : E) (n : ℕ) :
    (fun k => if k = n then a else b) ∈ cylA a b n :=
  fun _ _ => Set.mem_singleton _

private theorem cylA_disj {E : Type*} (a b : E) (hab : a ≠ b) {n n' : ℕ} (hne : n ≠ n')
    {x : ℕ → E} (hx : x ∈ cylA a b n) (hx' : x ∈ cylA a b n') : False := by
  rcases lt_or_gt_of_ne hne with h | h
  · have h1 : x n = a := by
      have := hx n (Set.mem_Iic.2 le_rfl)
      simpa using this
    have h2 : x n = b := by
      have := hx' n (Set.mem_Iic.2 h.le)
      simpa [hne] using this
    exact hab (h1.symm.trans h2)
  · have h1 : x n' = a := by
      have := hx' n' (Set.mem_Iic.2 le_rfl)
      simpa using this
    have h2 : x n' = b := by
      have := hx n' (Set.mem_Iic.2 h.le)
      simpa [Ne.symm hne] using this
    exact hab (h1.symm.trans h2)

/-- If a sequence of points of the form `k ↦ (if k = f m then a else b)` lies in `S`, and each
coordinate is eventually `b`, then the constant point `b` lies in `closure S`. -/
private theorem const_mem_closure_of_index {E : Type*} [TopologicalSpace E] (a b : E) (f : ℕ → ℕ)
    (hf : ∀ k, ∀ᶠ m in Filter.atTop, f m ≠ k) (S : Set (ℕ → E))
    (hS : ∀ m, (fun k => if k = f m then a else b) ∈ S) :
    (fun _ => b) ∈ closure S := by
  refine mem_closure_of_tendsto (f := fun m => fun k => if k = f m then a else b)
    (b := Filter.atTop) ?_ (Filter.Eventually.of_forall hS)
  rw [tendsto_pi_nhds]
  intro k
  refine Filter.Tendsto.congr' ?_ tendsto_const_nhds
  filter_upwards [hf k] with m hm
  have hk : k ≠ f m := fun h => hm h.symm
  simp [hk]

private theorem not_isExtremallyDisconnected_pi {E : Type*} [TopologicalSpace E]
    [DiscreteTopology E] (a b : E) (hab : a ≠ b) : ¬ ExtremallyDisconnected (ℕ → E) := by
  intro hED
  have hUo : IsOpen (⋃ m : ℕ, cylA a b (2 * m + 2)) :=
    isOpen_iUnion fun m => cylA_isOpen a b _
  have hVo : IsOpen (⋃ m : ℕ, cylA a b (2 * m + 1)) :=
    isOpen_iUnion fun m => cylA_isOpen a b _
  have hpU : (fun _ => b) ∈ closure (⋃ m : ℕ, cylA a b (2 * m + 2)) :=
    const_mem_closure_of_index a b (fun m => 2 * m + 2)
      (fun k => Filter.eventually_atTop.2 ⟨k, fun m hm => by show 2 * m + 2 ≠ k; omega⟩)
      _ (fun m => mem_iUnion.2 ⟨m, mem_cylA a b _⟩)
  have hpV : (fun _ => b) ∈ closure (⋃ m : ℕ, cylA a b (2 * m + 1)) :=
    const_mem_closure_of_index a b (fun m => 2 * m + 1)
      (fun k => Filter.eventually_atTop.2 ⟨k, fun m hm => by show 2 * m + 1 ≠ k; omega⟩)
      _ (fun m => mem_iUnion.2 ⟨m, mem_cylA a b _⟩)
  obtain ⟨z, hzU, hzV⟩ := mem_closure_iff.1 hpV _ (hED.open_closure _ hUo) hpU
  obtain ⟨w, hwV, hwU⟩ := mem_closure_iff.1 hzU _ hVo hzV
  obtain ⟨m, hm⟩ := mem_iUnion.1 hwU
  obtain ⟨m', hm'⟩ := mem_iUnion.1 hwV
  exact cylA_disj a b hab (by omega) hm hm'

/-- Engelking 6.2.D.ext-disc-product. The two-point discrete space `D` is extremally disconnected. This is the
factor used in the example of the remark (the remark presupposes it). -/
theorem twoPoint_isExtremallyDisconnected : IsExtremallyDisconnected TwoPoint :=
  isExtremallyDisconnected_of_discrete

/-- Engelking 6.2.D.ext-disc-product. The Cantor set `D^{ℵ₀}`, the countable power of the two-point discrete space,
is not extremally disconnected, even though each factor is. -/
theorem cantorSet_not_isExtremallyDisconnected : ¬ IsExtremallyDisconnected CantorSet :=
  fun h => not_isExtremallyDisconnected_pi (show TwoPoint from false) (show TwoPoint from true)
    Bool.false_ne_true h.2

/-- Engelking 6.2.D.ext-disc-product. The general form of the remark: there is a family of extremally disconnected
spaces whose Cartesian product is not extremally disconnected. The Cantor set gives the witness. -/
theorem exists_product_not_isExtremallyDisconnected :
    ∃ (ι : Type) (X : ι → Type u) (_ : ∀ i, TopologicalSpace (X i)),
      (∀ i, IsExtremallyDisconnected (X i)) ∧ ¬ IsExtremallyDisconnected (∀ i, X i) := by
  refine ⟨ℕ, fun _ => ULift.{u} TwoPoint, fun _ => inferInstance, fun _ => isExtremallyDisconnected_of_discrete, ?_⟩
  intro h
  exact not_isExtremallyDisconnected_pi (ULift.up (show TwoPoint from false))
    (ULift.up (show TwoPoint from true))
    (fun h' => absurd (congrArg ULift.down h') Bool.false_ne_true) h.2

end Engelking
