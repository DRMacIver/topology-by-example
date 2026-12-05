import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_D_large_Ind_homeo
import Engelking.Ch7.S7_3.I7_3_4
import Engelking.Ch7.S7_3.I7_3_5
import Engelking.Ch7.S7_3.I7_3_8
open Set Topology
namespace Engelking

universe u

/-- `Ind` is never below `-1`. -/
private theorem Ind_ge_neg_one_aux (Z : Type u) [TopologicalSpace Z] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind Z := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- A set whose `Ind` is at most `-1` is empty. -/
private theorem eq_empty_of_Ind_le_neg_one {Z : Type u} [TopologicalSpace Z] (S : Set Z)
    (h : Ind ↥S ≤ ((-1 : ℤ) : WithTop ℤ)) : S = ∅ :=
  Set.isEmpty_coe_sort.1 ((Ind_eq_neg_one_iff _).1 (le_antisymm h (Ind_ge_neg_one_aux _)))

/-- The `Ind` of an empty subspace is `-1`. -/
private theorem Ind_eq_neg_one_of_eq_empty {Z : Type u} [TopologicalSpace Z] (S : Set Z)
    (h : S = ∅) : Ind ↥S = ((-1 : ℤ) : WithTop ℤ) :=
  (Ind_eq_neg_one_iff _).2 (Set.isEmpty_coe_sort.2 h)

/-- The subspace `univ × S` of `X × Y` has the same `Ind` as `X × S`. -/
private theorem Ind_univ_prod_eq {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (S : Set Y) : Ind ↥((univ : Set X) ×ˢ S) = Ind (X × ↥S) :=
  Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨(Homeomorph.Set.prod (univ : Set X) S).trans
    ((Homeomorph.Set.univ X).prodCongr (Homeomorph.refl ↥S))⟩)

/-- The subspace `S × univ` of `X × Y` has the same `Ind` as `S × Y`. -/
private theorem Ind_prod_univ_eq {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (S : Set X) : Ind ↥(S ×ˢ (univ : Set Y)) = Ind (↥S × Y) :=
  Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨(Homeomorph.Set.prod S (univ : Set Y)).trans
    ((Homeomorph.refl ↥S).prodCongr (Homeomorph.Set.univ Y))⟩)

/-- Monotonicity of `Ind` under embeddings into a metrizable space. -/
private theorem Ind_le_of_isEmbedding {W Z : Type u} [TopologicalSpace W] [TopologicalSpace Z]
    (hW : IsMetrizable W) (e : Z → W) (he : Topology.IsEmbedding e) : Ind Z ≤ Ind W := by
  have h1 : Ind Z = Ind (Set.range e) :=
    Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨he.toHomeomorph⟩)
  rw [h1]
  exact Ind_subspace_le_Ind_of_isMetrizable hW _

/-- A product of metrizable spaces is metrizable. -/
private theorem isMetrizable_prod' {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsMetrizable X) (hY : IsMetrizable Y) : IsMetrizable (X × Y) := by
  have := isMetrizable_iff_metrizableSpace.1 hX
  have := isMetrizable_iff_metrizableSpace.1 hY
  exact isMetrizable_iff_metrizableSpace.2 inferInstance

/-- Products of locally finite families of sets form a locally finite family. -/
private theorem locallyFiniteSet_image2_prod {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {A : Set (Set X)} {B : Set (Set Y)} (hA : LocallyFiniteSet A) (hB : LocallyFiniteSet B) :
    LocallyFiniteSet (image2 (fun U V : Set _ => U ×ˢ V) A B) := by
  unfold LocallyFiniteSet LocallyFiniteFamily at hA hB ⊢
  rintro ⟨x, y⟩
  obtain ⟨U1, hU1, hfin1⟩ := hA x
  obtain ⟨U2, hU2, hfin2⟩ := hB y
  refine ⟨U1 ×ˢ U2, ⟨hU1.1.prod hU2.1, Set.mk_mem_prod hU1.2 hU2.2⟩, ?_⟩
  have hSA : {P : Set X | P ∈ A ∧ (U1 ∩ P).Nonempty}.Finite :=
    (hfin1.image (fun s : ↥A => (s : Set X))).subset (fun P hP => ⟨⟨P, hP.1⟩, hP.2, rfl⟩)
  have hSB : {Q : Set Y | Q ∈ B ∧ (U2 ∩ Q).Nonempty}.Finite :=
    (hfin2.image (fun s : ↥B => (s : Set Y))).subset (fun Q hQ => ⟨⟨Q, hQ.1⟩, hQ.2, rfl⟩)
  have hfinal : (Subtype.val '' {s : ↥(image2 (fun U V : Set _ => U ×ˢ V) A B) |
      ((U1 ×ˢ U2) ∩ (s : Set (X × Y))).Nonempty}).Finite := by
    refine (Set.Finite.image2 (fun P Q : Set _ => P ×ˢ Q) hSA hSB).subset ?_
    rintro _ ⟨⟨s, hs⟩, hsne, rfl⟩
    obtain ⟨P, hP, Q, hQ, rfl⟩ := hs
    obtain ⟨⟨a, b⟩, ⟨⟨ha1, hb1⟩, ⟨ha2, hb2⟩⟩⟩ := hsne
    exact ⟨P, ⟨hP, a, ha1, ha2⟩, Q, ⟨hQ, b, hb1, hb2⟩, rfl⟩
  exact Set.Finite.of_finite_image hfinal (fun _ _ _ _ h => Subtype.val_injective h)

/-- The induction for the product inequality, for integer bounds `m, n ≥ -1` with `m + n ≥ -1`
and `m + n ≤ k`. Strong induction on `k`. -/
private theorem prod_bound_aux (k : ℕ) :
    ∀ (m n : ℤ), -1 ≤ m → -1 ≤ n → -1 ≤ m + n → m + n ≤ (k : ℤ) →
      ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y],
        IsMetrizable X → IsMetrizable Y →
        Ind X ≤ ((m : ℤ) : WithTop ℤ) → Ind Y ≤ ((n : ℤ) : WithTop ℤ) →
        Ind (X × Y) ≤ ((m + n : ℤ) : WithTop ℤ) := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
  intro m n hm hn hmn hsum X Y _ _ hX hY hXb hYb
  rcases em (Nonempty X ∧ Nonempty Y) with ⟨⟨x0⟩, ⟨y0⟩⟩ | hne
  swap
  · have hE : IsEmpty (X × Y) := by
      rcases not_and_or.1 hne with h | h
      · exact ⟨fun p => (not_nonempty_iff.1 h).false p.1⟩
      · exact ⟨fun p => (not_nonempty_iff.1 h).false p.2⟩
    rw [(Ind_eq_neg_one_iff (X × Y)).2 hE]
    exact WithTop.coe_le_coe.2 hmn
  have hm0 : 0 ≤ m := by
    by_contra hlt
    have hm1 : m = -1 := by omega
    have h1 : Ind X = ((-1 : ℤ) : WithTop ℤ) :=
      le_antisymm (by rw [hm1] at hXb; exact hXb) (Ind_ge_neg_one_aux X)
    exact ((Ind_eq_neg_one_iff X).1 h1).false x0
  have hn0 : 0 ≤ n := by
    by_contra hlt
    have hn1 : n = -1 := by omega
    have h1 : Ind Y = ((-1 : ℤ) : WithTop ℤ) :=
      le_antisymm (by rw [hn1] at hYb; exact hYb) (Ind_ge_neg_one_aux Y)
    exact ((Ind_eq_neg_one_iff Y).1 h1).false y0
  obtain ⟨a, rfl⟩ : ∃ a : ℕ, (a : ℤ) = m := ⟨m.toNat, Int.toNat_of_nonneg hm0⟩
  obtain ⟨b, rfl⟩ : ∃ b : ℕ, (b : ℤ) = n := ⟨n.toNat, Int.toNat_of_nonneg hn0⟩
  -- Theorem 7.3.8 gives the σ-locally finite bases with boundary bounds.
  obtain ⟨BX, hBX, hBXs, hBXfr⟩ :=
    ((Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable hX a).1).1 hXb
  obtain ⟨BY, hBY, hBYs, hBYfr⟩ :=
    ((Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable hY b).1).1 hYb
  -- The product family is a base for X × Y.
  have hprodB : IsBase (image2 (fun U V : Set _ => U ×ˢ V) BX BY) :=
    isBase_iff_isTopologicalBasis.2
      (TopologicalSpace.IsTopologicalBasis.prod (isBase_iff_isTopologicalBasis.1 hBX)
        (isBase_iff_isTopologicalBasis.1 hBY))
  -- The product family is σ-locally finite.
  have hprodS : IsSigmaLocallyFiniteSet (image2 (fun U V : Set _ => U ×ˢ V) BX BY) := by
    unfold IsSigmaLocallyFiniteSet at hBXs hBYs ⊢
    obtain ⟨FX, hFX, hXeq⟩ := hBXs
    obtain ⟨FY, hFY, hYeq⟩ := hBYs
    refine ⟨fun p => image2 (fun U V : Set _ => U ×ˢ V) (FX (Nat.unpair p).1) (FY (Nat.unpair p).2),
      fun p => locallyFiniteSet_image2_prod (hFX _) (hFY _), ?_⟩
    ext W
    constructor
    · rintro ⟨U, hU, V, hV, rfl⟩
      rw [hXeq] at hU
      rw [hYeq] at hV
      obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hU
      obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hV
      refine Set.mem_iUnion.2 ⟨Nat.pair i j, ?_⟩
      rw [Nat.unpair_pair]
      exact ⟨U, hi, V, hj, rfl⟩
    · intro hW
      obtain ⟨p, hp⟩ := Set.mem_iUnion.1 hW
      obtain ⟨U, hU, V, hV, rfl⟩ := hp
      refine ⟨U, ?_, V, ?_, rfl⟩
      · rw [hXeq]
        exact Set.mem_iUnion.2 ⟨_, hU⟩
      · rw [hYeq]
        exact Set.mem_iUnion.2 ⟨_, hV⟩
  -- The boundary of every product box has `Ind ≤ a + b - 1`.
  have bdry : ∀ U ∈ BX, ∀ V ∈ BY,
      Ind ↥(frontier (U ×ˢ V)) ≤ ((((a + b : ℕ) : ℤ) - 1 : ℤ) : WithTop ℤ) := by
    intro U hU V hV
    have hFU : Ind ↥(frontier U) ≤ (((a : ℤ) - 1 : ℤ) : WithTop ℤ) := hBXfr U hU
    have hFV : Ind ↥(frontier V) ≤ (((b : ℤ) - 1 : ℤ) : WithTop ℤ) := hBYfr V hV
    have hsub : frontier (U ×ˢ V) ⊆ (univ ×ˢ frontier V) ∪ (frontier U ×ˢ univ) := by
      intro p hp
      rw [frontier_prod_eq] at hp
      rcases hp with hp | hp
      · exact Or.inl ⟨mem_univ _, hp.2⟩
      · exact Or.inr ⟨hp.1, mem_univ _⟩
    rcases Nat.eq_zero_or_pos (a + b) with hab | hpos
    · -- Case a + b = 0: both frontiers are empty, hence so is the frontier of the product.
      have hFUe : frontier U = ∅ := eq_empty_of_Ind_le_neg_one _ (by
        have e : ((a : ℤ) - 1) = -1 := by omega
        rw [e] at hFU
        exact hFU)
      have hFVe : frontier V = ∅ := eq_empty_of_Ind_le_neg_one _ (by
        have e : ((b : ℤ) - 1) = -1 := by omega
        rw [e] at hFV
        exact hFV)
      have hempty : frontier (U ×ˢ V) = ∅ := by
        apply Set.eq_empty_of_subset_empty
        intro p hp
        rcases hsub hp with h | h
        · simp [hFVe] at h
        · simp [hFUe] at h
      rw [Ind_eq_neg_one_of_eq_empty _ hempty]
      exact WithTop.coe_le_coe.2 (by omega)
    · -- Case a + b ≥ 1: apply the σ-locally finite sum theorem 7.3.5 to the frontier.
      have pieceA : Ind ↥(univ ×ˢ frontier V : Set (X × Y)) ≤
          (((a : ℤ) + ((b : ℤ) - 1) : ℤ) : WithTop ℤ) := by
        rcases Nat.eq_zero_or_pos b with hb0 | hbpos
        · have hFVe : frontier V = ∅ := eq_empty_of_Ind_le_neg_one _ (by
            have e : ((b : ℤ) - 1) = -1 := by omega
            rw [e] at hFV
            exact hFV)
          rw [Ind_eq_neg_one_of_eq_empty (univ ×ˢ frontier V : Set (X × Y)) (by rw [hFVe]; simp)]
          exact WithTop.coe_le_coe.2 (by omega)
        · rw [Ind_univ_prod_eq]
          exact ih (k - 1) (by omega) (a : ℤ) ((b : ℤ) - 1) (by omega) (by omega) (by omega)
            (by omega) X (frontier V) hX (isMetrizable_subset hY _) hXb hFV
      have pieceB : Ind ↥(frontier U ×ˢ (univ : Set Y)) ≤
          ((((a : ℤ) - 1) + (b : ℤ) : ℤ) : WithTop ℤ) := by
        rcases Nat.eq_zero_or_pos a with ha0 | hapos
        · have hFUe : frontier U = ∅ := eq_empty_of_Ind_le_neg_one _ (by
            have e : ((a : ℤ) - 1) = -1 := by omega
            rw [e] at hFU
            exact hFU)
          rw [Ind_eq_neg_one_of_eq_empty (frontier U ×ˢ (univ : Set Y)) (by rw [hFUe]; simp)]
          exact WithTop.coe_le_coe.2 (by omega)
        · rw [Ind_prod_univ_eq]
          exact ih (k - 1) (by omega) ((a : ℤ) - 1) (b : ℤ) (by omega) (by omega) (by omega)
            (by omega) (frontier U) Y (isMetrizable_subset hX _) hY hFU hYb
      have hZm : IsMetrizable ↥(frontier (U ×ˢ V)) :=
        isMetrizable_subset (isMetrizable_prod' hX hY) _
      let P : Set ↥(frontier (U ×ˢ V)) := Subtype.val ⁻¹' (univ ×ˢ frontier V)
      let Q : Set ↥(frontier (U ×ˢ V)) := Subtype.val ⁻¹' (frontier U ×ˢ univ)
      have hcov : IsClosedCover (fun s : Bool => cond s P Q) := by
        unfold IsClosedCover IsCover
        refine ⟨?_, ?_⟩
        · apply Set.eq_univ_of_forall
          intro z
          rcases hsub z.2 with h | h
          · exact Set.mem_iUnion.2 ⟨true, h⟩
          · exact Set.mem_iUnion.2 ⟨false, h⟩
        · intro s
          cases s
          · exact (isClosed_frontier.prod isClosed_univ).preimage continuous_subtype_val
          · exact (isClosed_univ.prod isClosed_frontier).preimage continuous_subtype_val
      have hsig : IsSigmaLocallyFiniteFamily (fun s : Bool => cond s P Q) := by
        unfold IsSigmaLocallyFiniteFamily
        refine ⟨fun _ => univ, fun _ => ?_, fun s => ⟨0, mem_univ s⟩⟩
        unfold LocallyFiniteFamily
        intro z
        exact ⟨univ, ⟨isOpen_univ, mem_univ _⟩, Set.toFinite _⟩
      have hF : ∀ s : Bool, Ind ↥((fun s : Bool => cond s P Q) s) ≤
          (((a + b - 1 : ℕ) : ℤ) : WithTop ℤ) := by
        intro s
        cases s
        · have hmet : IsMetrizable ↥(frontier U ×ˢ (univ : Set Y)) :=
            isMetrizable_subset (isMetrizable_prod' hX hY) _
          have hemb0 : Topology.IsEmbedding (fun z : ↥Q => z.1.1) :=
            Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal
          have hemb : Topology.IsEmbedding (Set.codRestrict (fun z : ↥Q => z.1.1)
              (frontier U ×ˢ (univ : Set Y)) (fun z => z.2)) :=
            Topology.IsEmbedding.codRestrict hemb0 _ _
          have e : ((a : ℤ) - 1 + (b : ℤ)) = ((a + b - 1 : ℕ) : ℤ) := by omega
          rw [e] at pieceB
          exact le_trans (Ind_le_of_isEmbedding hmet _ hemb) pieceB
        · have hmet : IsMetrizable ↥(univ ×ˢ frontier V : Set (X × Y)) :=
            isMetrizable_subset (isMetrizable_prod' hX hY) _
          have hemb0 : Topology.IsEmbedding (fun z : ↥P => z.1.1) :=
            Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal
          have hemb : Topology.IsEmbedding (Set.codRestrict (fun z : ↥P => z.1.1)
              (univ ×ˢ frontier V : Set (X × Y)) (fun z => z.2)) :=
            Topology.IsEmbedding.codRestrict hemb0 _ _
          have e : ((a : ℤ) + ((b : ℤ) - 1)) = ((a + b - 1 : ℕ) : ℤ) := by omega
          rw [e] at pieceA
          exact le_trans (Ind_le_of_isEmbedding hmet _ hemb) pieceA
      have hres : Ind ↥(frontier (U ×ˢ V)) ≤ (((a + b - 1 : ℕ) : ℤ) : WithTop ℤ) :=
        Ind_le_of_isMetrizable_of_isSigmaLocallyFiniteClosedCover hZm _ hcov hsig (a + b - 1) hF
      have e3 : ((a + b - 1 : ℕ) : ℤ) = ((a + b : ℕ) : ℤ) - 1 := by omega
      rw [e3] at hres
      exact hres
  have hbd : ∀ W ∈ image2 (fun U V : Set _ => U ×ˢ V) BX BY,
      Ind ↥(frontier W) ≤ ((((a + b : ℕ) : ℤ) - 1 : ℤ) : WithTop ℤ) := by
    rintro _ ⟨U, hU, V, hV, rfl⟩
    exact bdry U hU V hV
  have hfin := ((Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable
    (isMetrizable_prod' hX hY) (a + b)).1).2 ⟨_, hprodB, hprodS, hbd⟩
  rw [← Nat.cast_add]
  exact hfin

/-- Engelking 7.3.17. For metrizable spaces `X` and `Y`, at least one of them non-empty, the Brouwer-Čech
dimension of the product satisfies `Ind (X × Y) ≤ Ind X + Ind Y`. -/
theorem Ind_prod_le_Ind_add_Ind_of_isMetrizable {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsMetrizable X) (hY : IsMetrizable Y) (hne : Nonempty X ∨ Nonempty Y) :
    Ind (X × Y) ≤ Ind X + Ind Y := by
  by_cases hXt : Ind X = ⊤
  · rw [hXt, WithTop.top_add]
    exact le_top
  by_cases hYt : Ind Y = ⊤
  · rw [hYt, WithTop.add_top]
    exact le_top
  obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.1 hXt
  obtain ⟨b, hb⟩ := WithTop.ne_top_iff_exists.1 hYt
  have ha1 : -1 ≤ a := by
    have := Ind_ge_neg_one_aux X
    rw [← ha] at this
    exact WithTop.coe_le_coe.1 this
  have hb1 : -1 ≤ b := by
    have := Ind_ge_neg_one_aux Y
    rw [← hb] at this
    exact WithTop.coe_le_coe.1 this
  have hsum : -1 ≤ a + b := by
    rcases hne with ⟨x⟩ | ⟨y⟩
    · have h0 : 0 ≤ a := by
        by_contra hlt
        have hm1 : a = -1 := by omega
        have h1 : Ind X = ((-1 : ℤ) : WithTop ℤ) := by rw [← ha, hm1]
        exact (not_nonempty_iff.2 ((Ind_eq_neg_one_iff X).1 h1)) x
      omega
    · have h0 : 0 ≤ b := by
        by_contra hlt
        have hm1 : b = -1 := by omega
        have h1 : Ind Y = ((-1 : ℤ) : WithTop ℤ) := by rw [← hb, hm1]
        exact (not_nonempty_iff.2 ((Ind_eq_neg_one_iff Y).1 h1)) y
      omega
  have key := prod_bound_aux (a + b).toNat a b ha1 hb1 hsum (Int.self_le_toNat _) X Y hX hY
    (le_of_eq ha.symm) (le_of_eq hb.symm)
  rw [← ha, ← hb, ← WithTop.coe_add]
  exact key

end Engelking
