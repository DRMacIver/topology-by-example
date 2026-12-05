import Engelking.Glossary.Ch7
import Engelking.Ch2.S2_1.I2_1_7
import Engelking.Ch4.S4_1.I4_1_13
import Engelking.Ch2.S2_1.I2_1_D_perfectly_normal_is_hereditarily_normal
open Set Topology
namespace Engelking

universe u

/-- Helper: if `B` is closed in the subspace `Z` and `x ∈ Z` lies in the closure (in `X`) of the
image of `B`, then `x` (viewed in `Z`) lies in `B`. -/
private theorem mem_of_mem_closure_image_of_isClosed {X : Type u} [TopologicalSpace X] {Z : Set X}
    {B : Set Z} (hB : IsClosed B) {x : X} (hx : x ∈ Z)
    (hcl : x ∈ closure (Subtype.val '' B)) : (⟨x, hx⟩ : Z) ∈ B := by
  have h : closure B = Subtype.val ⁻¹' closure (Subtype.val '' B) :=
    Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image B
  have hm : (⟨x, hx⟩ : Z) ∈ closure B := by
    rw [h]
    exact hcl
  rwa [hB.closure_eq] at hm

/-- Engelking 7.3.7. In a metrizable space `X`, if a subspace `Z` has Brouwer-Čech dimension `Ind Z ≤ 0`,
then for every closed `A ⊆ X` and open `V ⊇ A` there is an open `U` with `A ⊆ U`, `closure U ⊆ V`
and `Z` disjoint from the frontier of `U`. -/
theorem exists_isOpen_subset_closure_subset_disjoint_frontier_of_Ind_subspace_le_zero
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (Z : Set X)
    (hZ : Ind ↥Z ≤ ((0 : ℤ) : WithTop ℤ))
    (A V : Set X) (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ V ∧ Z ∩ frontier U = ∅ := by
  -- A metrizable space is perfectly normal, hence hereditarily normal, hence T5.
  have hPN : IsPerfectlyNormal X := isPerfectlyNormal_of_isMetrizable hX
  have hHN : IsHereditarilyNormal X := isHereditarilyNormal_of_isPerfectlyNormal X hPN
  have hT5 : T5Space X := isT5Space_iff_t5Space.1 hHN
  -- Nested open sets `A ⊆ W1`, `closure W1 ⊆ W2`, `closure W2 ⊆ V`.
  obtain ⟨W2, hW2o, hAW2, hcW2⟩ := normal_exists_closure_subset hA hV hAV
  obtain ⟨W1, hW1o, hAW1, hcW1⟩ := normal_exists_closure_subset hA hW2o hAW2
  -- `Ind Z ≤ 0` gives, for the closed set `closure W1 ∩ Z` and open `W2 ∩ Z`, a clopen `U0` in `Z`.
  have hIZ : IndLargeLEShift 1 ↥Z := (Ind_le_iff (↥Z) 0).1 (by simpa using hZ)
  obtain ⟨U0, hU0o, hAZU0, hU0VZ, hfr⟩ :=
    hIZ (Subtype.val ⁻¹' closure W1) (Subtype.val ⁻¹' W2)
      (isClosed_closure.preimage continuous_subtype_val)
      (hW2o.preimage continuous_subtype_val)
      (fun z hz => hcW1 hz)
  have hfr' : IsEmpty ↥(frontier U0) := hfr
  have hfr0 : frontier U0 = ∅ := Set.isEmpty_coe_sort.1 hfr'
  -- `U0` is closed in `Z`.
  have hU0cl : ∀ z : Z, z ∈ closure U0 → z ∈ U0 := by
    intro z hz
    by_contra hn
    have hmem : z ∈ frontier U0 := ⟨hz, by rw [hU0o.interior_eq]; exact hn⟩
    simp [hfr0] at hmem
  -- Membership in `W0 := Subtype.val '' U0` in terms of `Z`.
  have hmemW0 : ∀ z : Z, (z : X) ∈ Subtype.val '' U0 ↔ z ∈ U0 := by
    intro z
    constructor
    · rintro ⟨z', hz', h⟩
      rwa [Subtype.ext h] at hz'
    · intro h
      exact ⟨z, h, rfl⟩
  -- (fa) points of `Z` in `closure W1` lie in `W0`.
  have hfa : ∀ x (hx : x ∈ Z), x ∈ closure W1 → x ∈ Subtype.val '' U0 :=
    fun x hx hcl => (hmemW0 ⟨x, hx⟩).2 (hAZU0 (show (⟨x, hx⟩ : Z) ∈ Subtype.val ⁻¹' closure W1 from hcl))
  -- (fb) `W0 ⊆ W2`, hence `closure W0 ⊆ V`.
  have hfb : Subtype.val '' U0 ⊆ W2 := by
    rintro _ ⟨z, hz, rfl⟩
    exact hU0VZ hz
  have hWV : Subtype.val '' U0 ⊆ V := fun y hy => hcW2 (subset_closure (hfb hy))
  have hcWV : closure (Subtype.val '' U0) ⊆ V := (closure_mono hfb).trans hcW2
  -- (fc) points of `Z` in `closure W0` lie in `W0`.
  have hfc : ∀ x (hx : x ∈ Z), x ∈ closure (Subtype.val '' U0) → x ∈ Subtype.val '' U0 :=
    fun x hx hcl => (hmemW0 ⟨x, hx⟩).2 (hU0cl _ (mem_of_mem_closure_image_of_isClosed
      isClosed_closure hx (closure_mono (Set.image_mono subset_closure) hcl)))
  -- (g) the set `Z \ W0` stays away from `W1`.
  have hg1 : closure (Subtype.val '' U0ᶜ) ⊆ W1ᶜ := by
    refine closure_minimal ?_ hW1o.isClosed_compl
    rintro _ ⟨z, hz, rfl⟩ hW1
    exact hz ((hmemW0 z).1 (hfa (z : X) z.2 (subset_closure hW1)))
  -- The two sets to be separated.
  have hST : AreSeparated (A ∪ Subtype.val '' U0) (Vᶜ ∪ Subtype.val '' U0ᶜ) := by
    unfold AreSeparated
    refine ⟨?_, ?_⟩
    · -- (A ∪ W0) ∩ closure (V^c ∪ (Z \ W0)) = ∅
      rw [Set.eq_empty_iff_forall_notMem]
      rintro x ⟨hxS, hxT⟩
      rw [closure_union, hV.isClosed_compl.closure_eq] at hxT
      rcases hxS with hxA | hxW
      · rcases hxT with hxV | hxc
        · exact hxV (hAV hxA)
        · exact hg1 hxc (hAW1 hxA)
      · rcases hxW with ⟨z, hz, rfl⟩
        rcases hxT with hxV | hxc
        · exact hxV (hWV ⟨z, hz, rfl⟩)
        · exact (mem_of_mem_closure_image_of_isClosed hU0o.isClosed_compl z.2 hxc) hz
    · -- closure (A ∪ W0) ∩ (V^c ∪ (Z \ W0)) = ∅
      rw [Set.eq_empty_iff_forall_notMem]
      rintro x ⟨hxS, hxT⟩
      rw [closure_union, hA.closure_eq] at hxS
      rcases hxS with hxA | hxcl
      · rcases hxT with hxV | ⟨z, hz, rfl⟩
        · exact hxV (hAV hxA)
        · exact hz ((hmemW0 z).1 (hfa (z : X) z.2 (subset_closure (hAW1 hxA))))
      · rcases hxT with hxV | ⟨z, hz, rfl⟩
        · exact hxV (hcWV hxcl)
        · exact hz ((hmemW0 z).1 (hfc (z : X) z.2 hxcl))
  -- Separate by open sets `U ⊇ A ∪ W0` and `V' ⊇ Vᶜ ∪ (Z \ W0)` (hereditary normality).
  obtain ⟨U, V', hU, hV', hSU, hTV', hUV'⟩ :=
    (isHereditarilyNormal_iff_forall_areSeparated X hT5.toT1Space).1 hHN _ _ hST
  have hcl : closure U ⊆ V'ᶜ :=
    closure_minimal (fun u hu hv => (Set.eq_empty_iff_forall_notMem.1 hUV') u ⟨hu, hv⟩)
      hV'.isClosed_compl
  refine ⟨U, hU, fun x hx => hSU (Set.mem_union_left _ hx), ?_, ?_⟩
  · intro x hx
    by_contra hxV
    exact hcl hx (hTV' (Set.mem_union_left _ hxV))
  · rw [Set.eq_empty_iff_forall_notMem]
    rintro x ⟨hxZ, hxfr⟩
    obtain ⟨hxcl, hxint⟩ : x ∈ closure U ∧ x ∉ interior U := hxfr
    rw [hU.interior_eq] at hxint
    by_cases hxW : x ∈ Subtype.val '' U0
    · exact hxint (hSU (Set.mem_union_right _ hxW))
    · have hxZ' : (⟨x, hxZ⟩ : Z) ∈ U0ᶜ := fun h => hxW ((hmemW0 ⟨x, hxZ⟩).2 h)
      exact hcl hxcl (hTV' (Set.mem_union_right _ ⟨⟨x, hxZ⟩, hxZ', rfl⟩))

end Engelking
