import Engelking.Glossary.Ch7
import Engelking.Ch1.S1_1.I1_1_14
import Engelking.Ch7.S7_3.I7_3_6
import Engelking.Ch7.S7_3.I7_3_8
import Engelking.Ch7.S7_3.I7_3_15
open Set Topology
namespace Engelking

universe u

/-! Helper lemmas for the covering claim. -/

/-- Local finiteness of a family of sets, unfolded to finiteness of the set of members meeting a neighbourhood. -/
private lemma locFin_set_iff {X : Type u} [TopologicalSpace X] {𝓕 : Set (Set X)} :
    LocallyFiniteSet 𝓕 ↔ ∀ x : X, ∃ U, IsNbhd x U ∧ {A | A ∈ 𝓕 ∧ (U ∩ A).Nonempty}.Finite := by
  unfold LocallyFiniteSet LocallyFiniteFamily
  constructor
  · intro h x
    obtain ⟨U, hU, hfin⟩ := h x
    refine ⟨U, hU, ?_⟩
    refine (hfin.image Subtype.val).subset ?_
    rintro A ⟨hA, hne⟩
    exact ⟨⟨A, hA⟩, hne, rfl⟩
  · intro h x
    obtain ⟨U, hU, hfin⟩ := h x
    refine ⟨U, hU, ?_⟩
    refine (Set.Finite.preimage Subtype.val_injective.injOn hfin).subset ?_
    rintro s hs
    exact ⟨s.2, hs⟩

/-- A union of two locally finite families is locally finite. -/
private lemma locFin_set_union {X : Type u} [TopologicalSpace X] {𝓕 𝓖 : Set (Set X)}
    (hF : LocallyFiniteSet 𝓕) (hG : LocallyFiniteSet 𝓖) : LocallyFiniteSet (𝓕 ∪ 𝓖) := by
  rw [locFin_set_iff] at hF hG ⊢
  intro x
  obtain ⟨U, hU, hfin⟩ := hF x
  obtain ⟨V, hV, hfin'⟩ := hG x
  refine ⟨U ∩ V, ⟨hU.1.inter hV.1, hU.2, hV.2⟩, ?_⟩
  refine (hfin.union hfin').subset ?_
  rintro A ⟨hA | hA, hne⟩
  · exact Set.mem_union_left _ ⟨hA, hne.mono fun y (hy : y ∈ U ∩ V ∩ A) => ⟨hy.1.1, hy.2⟩⟩
  · exact Set.mem_union_right _ ⟨hA, hne.mono fun y (hy : y ∈ U ∩ V ∩ A) => ⟨hy.1.2, hy.2⟩⟩

/-- The sets of `F 0, …, F m` form a locally finite family, for a locally finite sequence `F`. -/
private lemma locFin_upto {X : Type u} [TopologicalSpace X] (F : ℕ → Set (Set X))
    (hF : ∀ n, LocallyFiniteSet (F n)) (m : ℕ) :
    LocallyFiniteSet {W | ∃ k ≤ m, W ∈ F k} := by
  induction m with
  | zero =>
    have h0 : {W | ∃ k ≤ 0, W ∈ F k} = F 0 := by
      ext W
      simp
    rw [h0]
    exact hF 0
  | succ m ih =>
    have hs : {W | ∃ k ≤ m + 1, W ∈ F k} = {W | ∃ k ≤ m, W ∈ F k} ∪ F (m + 1) := by
      ext W
      constructor
      · rintro ⟨k, hk, hW⟩
        rcases Nat.lt_or_ge k (m + 1) with h | h
        · exact Or.inl ⟨k, by omega, hW⟩
        · have hkm : k = m + 1 := by omega
          subst hkm
          exact Or.inr hW
      · rintro (⟨k, hk, hW⟩ | hW)
        · exact ⟨k, by omega, hW⟩
        · exact ⟨m + 1, le_rfl, hW⟩
    rw [hs]
    exact locFin_set_union ih (hF (m + 1))

/-- A union of a locally finite family of clopen sets, taken over a subfamily, is clopen. -/
private lemma isClopen_sUnion_of_locFin' {X : Type u} [TopologicalSpace X] {𝓕 𝓖 : Set (Set X)}
    (hF : LocallyFiniteSet 𝓕) (hclopen : ∀ U ∈ 𝓕, IsClopen U) (hG : 𝓖 ⊆ 𝓕) :
    IsClopen (⋃₀ 𝓖) := by
  refine ⟨?_, isOpen_sUnion fun U hU => (hclopen U (hG hU)).2⟩
  have hF' : LocallyFinite (fun U : 𝓕 => (U : Set X)) := locallyFiniteFamily_iff.1 hF
  have hinj : Function.Injective (fun U : 𝓖 => (⟨U.1, hG U.2⟩ : 𝓕)) := by
    intro a b h
    apply Subtype.ext
    have h' := congrArg (fun p : 𝓕 => (p : Set X)) h
    exact h'
  have hG' : LocallyFinite ((fun U : 𝓕 => (U : Set X)) ∘ fun U : 𝓖 => (⟨U.1, hG U.2⟩ : 𝓕)) :=
    LocallyFinite.comp_injective hF' hinj
  have heq : ⋃₀ 𝓖 = ⋃ U : 𝓖, (U : Set X) := by
    ext x
    simp [mem_sUnion]
  rw [heq]
  exact hG'.isClosed_iUnion fun U => (hclopen U (hG U.2)).1

/-- A set `Y` with `Ind Y ≤ -1` is empty. -/
private lemma isEmpty_of_Ind_le_neg_one {Y : Type u} [TopologicalSpace Y]
    (h : Ind Y ≤ ((((0 : ℕ) : ℤ) - 1 : ℤ) : WithTop ℤ)) : IsEmpty Y := by
  classical
  have h0 : IndLargeLEShift 0 Y := by
    unfold Ind levelValue at h
    split_ifs at h with hk
    · have h' := WithTop.coe_le_coe.1 h
      have hle : Nat.find hk = 0 := by omega
      rw [← hle]
      exact Nat.find_spec hk
    · simp at h
  exact h0

/-- Disjointification of a family of clopen sets along a well-founded order whose predecessor families
are locally finite: the members minus the union of their predecessors form a disjoint clopen cover. -/
private lemma exists_disjoint_clopen_refinement {X : Type u} [TopologicalSpace X]
    (𝓑 : Set (Set X)) (hcov : IsCoverSet 𝓑) (hcl : ∀ U ∈ 𝓑, IsClopen U)
    (r : Set X → Set X → Prop) (hwf : WellFounded r)
    (htri : ∀ U ∈ 𝓑, ∀ V ∈ 𝓑, U ≠ V → r U V ∨ r V U)
    (hloc : ∀ U ∈ 𝓑, ∃ 𝓕 : Set (Set X), LocallyFiniteSet 𝓕 ∧ (∀ W ∈ 𝓕, IsClopen W) ∧
      ∀ W ∈ 𝓑, r W U → W ∈ 𝓕) :
    ∃ 𝓥 : Set (Set X), IsCoverSet 𝓥 ∧ (∀ V ∈ 𝓥, IsClopen V) ∧ 𝓥.PairwiseDisjoint id ∧
      ∀ V ∈ 𝓥, ∃ U ∈ 𝓑, V ⊆ U := by
  have hGclopen : ∀ U ∈ 𝓑, IsClopen (⋃₀ {W | W ∈ 𝓑 ∧ r W U}) := by
    intro U hU
    obtain ⟨𝓕, hF, hcl', hsub⟩ := hloc U hU
    exact isClopen_sUnion_of_locFin' hF hcl' (fun W hW => hsub W hW.1 hW.2)
  refine ⟨{V | ∃ U ∈ 𝓑, V = U \ ⋃₀ {W | W ∈ 𝓑 ∧ r W U}}, ?_, ?_, ?_, ?_⟩
  · unfold IsCoverSet
    apply eq_univ_of_forall
    intro x
    have hxU : ({U | U ∈ 𝓑 ∧ x ∈ U} : Set (Set X)).Nonempty := by
      have hx : x ∈ ⋃₀ 𝓑 := by
        rw [hcov]
        exact mem_univ x
      obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 hx
      exact ⟨U, hU, hxU⟩
    obtain ⟨U, ⟨hU𝓑, hxU⟩, hmin⟩ := hwf.has_min _ hxU
    refine mem_sUnion.2 ⟨U \ ⋃₀ {W | W ∈ 𝓑 ∧ r W U}, ⟨U, hU𝓑, rfl⟩, hxU, fun hx => ?_⟩
    obtain ⟨W, ⟨hW𝓑, hrW⟩, hxW⟩ := mem_sUnion.1 hx
    exact hmin W ⟨hW𝓑, hxW⟩ hrW
  · rintro V ⟨U, hU, rfl⟩
    exact (hcl U hU).diff (hGclopen U hU)
  · intro V1 hV1 V2 hV2 hne
    obtain ⟨U1, hU1, rfl⟩ := hV1
    obtain ⟨U2, hU2, rfl⟩ := hV2
    have hUne : U1 ≠ U2 := fun h => hne (by rw [h])
    show Disjoint (U1 \ ⋃₀ {W | W ∈ 𝓑 ∧ r W U1}) (U2 \ ⋃₀ {W | W ∈ 𝓑 ∧ r W U2})
    rcases htri U1 hU1 U2 hU2 hUne with h | h
    · refine Set.disjoint_left.2 fun y hy1 hy2 => ?_
      exact hy2.2 (mem_sUnion.2 ⟨U1, ⟨hU1, h⟩, hy1.1⟩)
    · refine Set.disjoint_left.2 fun y hy1 hy2 => ?_
      exact hy1.2 (mem_sUnion.2 ⟨U2, ⟨hU2, h⟩, hy2.1⟩)
  · rintro V ⟨U, hU, rfl⟩
    exact ⟨U, hU, sdiff_subset⟩

/-- Engelking 7.3.15-cover-claim. In the proof of 7.3.15, for a metrizable space `X` with `Ind X = 0`
and any metric `ρ` inducing its topology, and for each `i ≥ 1`, there is a cover of `X` by pairwise
disjoint open-and-closed sets, each of `ρ`-diameter less than `1/i`. The diameter is finite: each member
is `ρ`-bounded (`diamWith` is a supremum, which is `0` on unbounded sets, so boundedness is stated separately). -/
theorem exists_pairwiseDisjoint_clopen_cover_diam_lt {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) (hInd : Ind X = ((0 : ℤ) : WithTop ℤ))
    (ρ : X → X → ℝ) (hρ : IsMetricOn ρ) (i : ℕ) (hi : 1 ≤ i) :
    ∃ 𝓥 : Set (Set X), IsCoverSet 𝓥 ∧ (∀ V ∈ 𝓥, IsClopen V) ∧
      𝓥.PairwiseDisjoint id ∧
      ∀ V ∈ 𝓥, BddAbove ((fun p : X × X => ρ p.1 p.2) '' (V ×ˢ V)) ∧
        diamWith ρ V < 1 / ((i : ℕ) : ℝ) := by
  obtain ⟨t, ht⟩ : ∃ t : ℝ, t = 1 / ((i : ℕ) : ℝ) := ⟨_, rfl⟩
  rw [← ht]
  have ht0 : 0 < t := by
    rw [ht]
    exact one_div_pos.2 (Nat.cast_pos.2 (by omega))
  -- Step 1: a σ-locally finite base of clopen sets (Theorem 7.3.8 with `n = 0`).
  have hInd0 : Ind X ≤ (((0 : ℕ) : ℤ) : WithTop ℤ) := by
    rw [hInd]
    simp
  obtain ⟨B, hB, hσ, hfr⟩ :=
    (Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable hX 0).1.1 hInd0
  have hBcl : ∀ U ∈ B, IsClopen U := by
    intro U hU
    rw [isClopen_iff_frontier_eq_empty]
    exact Set.isEmpty_coe_sort.1 (isEmpty_of_Ind_le_neg_one (hfr U hU))
  obtain ⟨F, hF, hBF⟩ := hσ
  -- Step 2: the metric facts.
  have hrefl : ∀ x, ρ x x = 0 := hρ.1.1.1
  have hsymm : ∀ x y, ρ x y = ρ y x := hρ.1.1.2.2.1
  have htri' : ∀ x y z, ρ x z ≤ ρ x y + ρ y z := hρ.1.1.2.2.2
  have hopen_iff : ∀ U : Set X, IsOpen U ↔
      ∀ x ∈ U, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U := by
    intro U
    rw [← hρ.2]
    exact isOpen_metricTopology_iff
  have hbase : ∀ (x : X) (V : Set X), IsOpen V → x ∈ V → ∃ U ∈ B, x ∈ U ∧ U ⊆ V := by
    intro x V hV hxV
    obtain ⟨A, hAB, hVA⟩ := hB.2 V hV ⟨x, hxV⟩
    have hxU : x ∈ ⋃₀ A := by
      rw [← hVA]
      exact hxV
    obtain ⟨U, hUA, hxU⟩ := mem_sUnion.1 hxU
    refine ⟨U, hAB hUA, hxU, ?_⟩
    rw [hVA]
    exact subset_sUnion_of_mem hUA
  -- Step 3: the members of `B` of small diameter.
  obtain ⟨𝓑, h𝓑⟩ : ∃ 𝓑 : Set (Set X), 𝓑 = {U | U ∈ B ∧ ∀ p ∈ U, ∀ q ∈ U, ρ p q ≤ t / 2} :=
    ⟨_, rfl⟩
  have h𝓑mem : ∀ U, U ∈ 𝓑 ↔ U ∈ B ∧ ∀ p ∈ U, ∀ q ∈ U, ρ p q ≤ t / 2 := by
    intro U
    subst h𝓑
    exact Iff.rfl
  have hcl𝓑 : ∀ U ∈ 𝓑, IsClopen U := fun U hU => hBcl U ((h𝓑mem U).1 hU).1
  have hcov𝓑 : IsCoverSet 𝓑 := by
    unfold IsCoverSet
    apply eq_univ_of_forall
    intro x
    have hball : IsOpen {y | ρ x y < t / 4} := by
      rw [hopen_iff]
      intro y hy
      have hy' : ρ x y < t / 4 := hy
      refine ⟨t / 4 - ρ x y, by linarith, fun z hz => ?_⟩
      show ρ x z < t / 4
      have h1 := htri' x y z
      linarith
    have hxball : x ∈ {y | ρ x y < t / 4} := by
      show ρ x x < t / 4
      rw [hrefl]
      linarith
    obtain ⟨U, hUB, hxU, hUsub⟩ := hbase x _ hball hxball
    refine mem_sUnion.2 ⟨U, (h𝓑mem U).2 ⟨hUB, fun p hp q hq => ?_⟩, hxU⟩
    have hp' : ρ x p < t / 4 := hUsub hp
    have hq' : ρ x q < t / 4 := hUsub hq
    have h1 := htri' p x q
    have h2 := hsymm p x
    linarith
  -- Step 4: the order of the members, first by block index, then by a well-ordering.
  obtain ⟨blk, hblkB, hblkle⟩ : ∃ blk : Set X → ℕ, (∀ U ∈ B, U ∈ F (blk U)) ∧
      ∀ (U : Set X) (n : ℕ), U ∈ F n → blk U ≤ n := by
    refine ⟨fun U => sInf {n | U ∈ F n}, fun U hU => ?_, fun U n hn => Nat.sInf_le hn⟩
    have hU' := hU
    rw [hBF] at hU'
    obtain ⟨n, hn⟩ := mem_iUnion.1 hU'
    exact Nat.sInf_mem (s := {n | U ∈ F n}) ⟨n, hn⟩
  obtain ⟨r, hr⟩ : ∃ r : Set X → Set X → Prop,
      r = InvImage (Prod.Lex (· < ·) WellOrderingRel) (fun U : Set X => (blk U, U)) :=
    ⟨_, rfl⟩
  have hwf : WellFounded r := by
    rw [hr]
    exact InvImage.wf _ (WellFounded.prod_lex wellFounded_lt WellOrderingRel.isWellOrder.wf)
  have htri : ∀ U ∈ 𝓑, ∀ V ∈ 𝓑, U ≠ V → r U V ∨ r V U := by
    intro U _ V _ hne
    rw [hr]
    rcases lt_trichotomy (blk U) (blk V) with h | h | h
    · exact Or.inl (Prod.lex_def.2 (Or.inl h))
    · rcases trichotomous_of WellOrderingRel U V with h' | h' | h'
      · exact Or.inl (Prod.lex_def.2 (Or.inr ⟨h, h'⟩))
      · exact absurd h' hne
      · exact Or.inr (Prod.lex_def.2 (Or.inr ⟨h.symm, h'⟩))
    · exact Or.inr (Prod.lex_def.2 (Or.inl h))
  -- Step 5: the predecessors of a member lie in finitely many blocks, hence are locally finite.
  have hloc : ∀ U ∈ 𝓑, ∃ 𝓕 : Set (Set X), LocallyFiniteSet 𝓕 ∧ (∀ W ∈ 𝓕, IsClopen W) ∧
      ∀ W ∈ 𝓑, r W U → W ∈ 𝓕 := by
    intro U hU
    refine ⟨{W | ∃ k ≤ blk U, W ∈ F k}, locFin_upto F hF (blk U), ?_, ?_⟩
    · rintro W ⟨k, _, hWk⟩
      exact hBcl W (by rw [hBF]; exact mem_iUnion.2 ⟨k, hWk⟩)
    · intro W hW hrW
      have hle : blk W ≤ blk U := by
        rw [hr] at hrW
        rcases Prod.lex_def.1 hrW with h | ⟨h, _⟩
        · exact le_of_lt h
        · exact le_of_eq h
      exact ⟨blk W, hle, hblkB W ((h𝓑mem W).1 hW).1⟩
  -- Step 6: disjointify.
  obtain ⟨𝓥, hcov𝓥, hcl𝓥, hdisj𝓥, hsub𝓥⟩ :=
    exists_disjoint_clopen_refinement 𝓑 hcov𝓑 hcl𝓑 r hwf htri hloc
  refine ⟨𝓥, hcov𝓥, hcl𝓥, hdisj𝓥, fun V hV => ?_⟩
  obtain ⟨U, hU𝓑, hVU⟩ := hsub𝓥 V hV
  have hbd : ∀ p ∈ V, ∀ q ∈ V, ρ p q ≤ t / 2 := fun p hp q hq =>
    ((h𝓑mem U).1 hU𝓑).2 p (hVU hp) q (hVU hq)
  have hbdd : BddAbove ((fun p : X × X => ρ p.1 p.2) '' (V ×ˢ V)) := by
    refine ⟨t / 2, ?_⟩
    rintro _ ⟨⟨p, q⟩, ⟨hp, hq⟩, rfl⟩
    exact hbd p hp q hq
  refine ⟨hbdd, ?_⟩
  have hle : diamWith ρ V ≤ t / 2 := by
    unfold diamWith
    apply Real.sSup_le
    · rintro _ ⟨⟨p, q⟩, ⟨hp, hq⟩, rfl⟩
      exact hbd p hp q hq
    · linarith
  linarith

end Engelking
