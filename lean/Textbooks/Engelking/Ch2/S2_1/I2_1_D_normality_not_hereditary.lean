import Engelking.Glossary.Ch2
open Set Topology
namespace Engelking

universe u

/-! Local helpers. The book's witness (Example 2.3.36) is built from the one-point
compactifications `A(ℵ₀)` and `A(𝔠)` of discrete spaces. We reproduce that argument here in
universe `u` (via `ULift`), so that the item does not depend on later items of the book. -/

/-- A copy of `S` carrying the discrete topology. -/
private def dscCopy (S : Type u) : Type u := S

private instance dscCopyTop (S : Type u) : TopologicalSpace (dscCopy S) := ⊥

private instance dscCopyDiscrete (S : Type u) : DiscreteTopology (dscCopy S) := ⟨rfl⟩

/-- The one-point space over a discrete set `S`; its accumulation point is `OnePoint.infty`. -/
private abbrev alexD (S : Type u) : Type u := OnePoint (dscCopy S)

/-- The subspace `X × Y \ {(∞, ∞)}`. -/
private def zSet (S T : Type u) : Set (alexD S × alexD T) :=
  {(OnePoint.infty, OnePoint.infty)}ᶜ

private theorem mem_zSet_iff {S T : Type u} {a : alexD S} {b : alexD T} :
    (a, b) ∈ zSet S T ↔ ¬ (a = OnePoint.infty ∧ b = OnePoint.infty) := by
  simp [zSet, Prod.ext_iff]

private theorem finite_not_mem_of_isOpen' {S : Type u} {Q : Set (alexD S)}
    (hQ : IsOpen Q) (h : (OnePoint.infty : alexD S) ∈ Q) :
    {s : S | OnePoint.some (s : dscCopy S) ∉ Q}.Finite :=
  ((OnePoint.isOpen_iff_of_mem h).1 hQ).2.finite_of_discrete

private theorem isNormalSpace_prod_alexD (S T : Type u) :
    IsNormalSpace (alexD S × alexD T) := by
  rw [isNormalSpace_iff_t4Space]
  infer_instance

private theorem not_isNormalSpace_zSet {S T : Type u} [Countable S] [Infinite S]
    (hT : ¬ Countable T) : ¬ IsNormalSpace ↥(zSet S T) := by
  rintro ⟨-, hN⟩
  have hAc : IsClosed {z : ↥(zSet S T) | z.1.2 = OnePoint.infty} :=
    isClosed_singleton.preimage (continuous_snd.comp continuous_subtype_val)
  have hBc : IsClosed {z : ↥(zSet S T) | z.1.1 = OnePoint.infty} :=
    isClosed_singleton.preimage (continuous_fst.comp continuous_subtype_val)
  have hdisj : {z : ↥(zSet S T) | z.1.2 = OnePoint.infty} ∩
      {z : ↥(zSet S T) | z.1.1 = OnePoint.infty} = ∅ := by
    ext z
    simp only [Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false,
      not_and]
    intro h1 h2
    exact (mem_zSet_iff (a := z.1.1) (b := z.1.2)).1 z.2 ⟨h2, h1⟩
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hN _ _ hAc hBc hdisj
  obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 hU
  obtain ⟨O', hO', hOV⟩ := isOpen_induced_iff.1 hV
  have memU : ∀ z : ↥(zSet S T), z ∈ U ↔ z.1 ∈ O := fun z => by rw [← hOU]; rfl
  have memV : ∀ z : ↥(zSet S T), z ∈ V ↔ z.1 ∈ O' := fun z => by rw [← hOV]; rfl
  -- Every point `(x, ∞)` with `x` finite lies in `U`.
  have hA_mem : ∀ x : S,
      ((OnePoint.some (x : dscCopy S)), (OnePoint.infty : alexD T)) ∈ O := by
    intro x
    have hzZ : ((OnePoint.some (x : dscCopy S)), (OnePoint.infty : alexD T)) ∈ zSet S T :=
      mem_zSet_iff.2 fun h => OnePoint.coe_ne_infty _ h.1
    have hmem := hAU (show (⟨_, hzZ⟩ : ↥(zSet S T)) ∈
      {z : ↥(zSet S T) | z.1.2 = OnePoint.infty} from rfl)
    exact (memU _).1 hmem
  choose u v hu hv hxu hyv hsub using
    fun x : S => isOpen_prod_iff.1 hO _ _ (hA_mem x)
  -- The finitely many bad points of each `v x` form a countable set; pick `y` outside it.
  have hfin : ∀ x : S, {s : T | OnePoint.some (s : dscCopy T) ∉ v x}.Finite :=
    fun x => finite_not_mem_of_isOpen' (hv x) (hyv x)
  have hcount : (⋃ x : S, {s : T | OnePoint.some (s : dscCopy T) ∉ v x}).Countable :=
    Set.countable_iUnion fun x => (hfin x).countable
  obtain ⟨y, hy⟩ : ∃ y : T,
      y ∉ ⋃ x : S, {s : T | OnePoint.some (s : dscCopy T) ∉ v x} := by
    by_contra hcon
    simp only [not_exists, not_not] at hcon
    exact hT (Set.countable_univ_iff.mp (Set.Countable.mono (fun t _ => hcon t) hcount))
  have hyv' : ∀ x : S, (OnePoint.some (y : dscCopy T)) ∈ v x := by
    intro x
    by_contra h
    exact hy (Set.mem_iUnion.2 ⟨x, h⟩)
  -- Hence the whole "row" over `y` lies in `O`, i.e. in `U`.
  have hrowO : ∀ x : S,
      ((OnePoint.some (x : dscCopy S)), (OnePoint.some (y : dscCopy T))) ∈ O :=
    fun x => hsub x (Set.mk_mem_prod (hxu x) (hyv' x))
  -- The point `(∞, y)` lies in `V`; a neighbourhood of it in `V` meets the row over `y`.
  have hzB : ((OnePoint.infty : alexD S), (OnePoint.some (y : dscCopy T))) ∈ zSet S T :=
    mem_zSet_iff.2 fun h => OnePoint.coe_ne_infty _ h.2
  have hBy := hBV (show (⟨_, hzB⟩ : ↥(zSet S T)) ∈
    {z : ↥(zSet S T) | z.1.1 = OnePoint.infty} from rfl)
  obtain ⟨u', v', hu', hv', hinf, hyy, hsub'⟩ :=
    isOpen_prod_iff.1 hO' _ _ ((memV _).1 hBy)
  have hfin' := finite_not_mem_of_isOpen' hu' hinf
  obtain ⟨x, hx⟩ : ∃ x : S, OnePoint.some (x : dscCopy S) ∈ u' := by
    by_contra hcon
    simp only [not_exists] at hcon
    exact Set.infinite_univ (hfin'.subset fun t _ => hcon t)
  have hzZ : ((OnePoint.some (x : dscCopy S)), (OnePoint.some (y : dscCopy T))) ∈ zSet S T :=
    mem_zSet_iff.2 fun h => OnePoint.coe_ne_infty _ h.1
  have hboth : (⟨_, hzZ⟩ : ↥(zSet S T)) ∈ U ∩ V :=
    ⟨(memU _).2 (hrowO x), (memV _).2 (hsub' (Set.mk_mem_prod hx hyy))⟩
  rw [hUV] at hboth
  simp at hboth

/-- Engelking 2.1.D.normality-not-hereditary.
Normality is not a hereditary property: it is not the case that every subspace of every
normal space is normal. The witness is constructed in the book's Example 2.3.36. -/
theorem not_isHereditary_isNormalSpace : ¬ IsHereditary.{u} IsNormalSpace := by
  intro h
  have hT : ¬ Countable (ULift.{u} ℝ) := fun hc => by
    have : Countable ℝ := ULift.up_injective.countable
    exact Cardinal.not_countable_real Set.countable_univ
  exact not_isNormalSpace_zSet (S := ULift.{u} ℕ) (T := ULift.{u} ℝ) hT
    (h (alexD (ULift.{u} ℕ) × alexD (ULift.{u} ℝ)) (isNormalSpace_prod_alexD _ _)
      (zSet (ULift.{u} ℕ) (ULift.{u} ℝ)))

end Engelking
