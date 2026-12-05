import Engelking.Glossary.Ch7
import Engelking.Ch2.S2_3.I2_3_20
import Engelking.Ch4.S4_2.I4_2_12
import Engelking.Ch4.S4_2.I4_2_D_baire_space
import Engelking.Ch7.S7_3.I7_3_14
open Set Topology
namespace Engelking

universe u

/-! Helper facts. A clopen set between a closed set and an open superset, from `Ind = 0`. -/

/-- Helper: in a space with `Ind = 0`, a closed set inside an open set is enclosed by a clopen set
lying inside that open set. -/
private lemma i7315_clopen_between {Y : Type u} [TopologicalSpace Y]
    (hI : Ind Y = ((0 : ℤ) : WithTop ℤ)) (A V : Set Y) (hA : IsClosed A) (hV : IsOpen V)
    (hAV : A ⊆ V) : ∃ C : Set Y, IsClopen C ∧ A ⊆ C ∧ C ⊆ V := by
  have h0 : Ind Y ≤ (((0 : ℕ) : ℤ) : WithTop ℤ) := by
    rw [hI]
    simp
  have h1 : IndLargeLEShift (0 + 1) Y := (Ind_le_iff Y 0).1 h0
  have h' : ∀ (A V : Set Y), IsClosed A → IsOpen V → A ⊆ V → ∃ U : Set Y, IsOpen U ∧
      A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift 0 ↥(frontier U) := h1
  obtain ⟨U, _, hAU, hUV, hfr⟩ := h' A V hA hV hAV
  have hE : IsEmpty ↥(frontier U) := hfr
  exact ⟨U, isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hE), hAU, hUV⟩

/-- Helper: open balls of a metric inducing the topology are open. -/
private lemma i7315_isOpen_openBall {Y : Type u} [TopologicalSpace Y] {ρ : Y → Y → ℝ}
    (hρ : IsMetricOn ρ) (x : Y) (r : ℝ) : IsOpen (openBall ρ x r) := by
  have key : @IsOpen Y (metricTopology ρ) (openBall ρ x r) := by
    rw [isOpen_metricTopology_iff]
    intro y hy
    have hy' : ρ x y < r := hy
    refine ⟨r - ρ x y, by linarith, fun z hz => ?_⟩
    show ρ x z < r
    have htri := hρ.1.1.2.2.2 x y z
    linarith
  rw [hρ.2] at key
  exact key

/-- Helper: every point has arbitrarily small clopen neighbourhoods (of `ρ`-diameter below `δ`). -/
private lemma i7315_small_clopen {Y : Type u} [TopologicalSpace Y] [T1Space Y]
    (hI : Ind Y = ((0 : ℤ) : WithTop ℤ)) {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) {δ : ℝ}
    (hδ : 0 < δ) (x : Y) :
    ∃ W : Set Y, IsClopen W ∧ x ∈ W ∧ ∀ y ∈ W, ∀ z ∈ W, ρ y z < δ := by
  obtain ⟨W, hW, hxW, hWsub⟩ := i7315_clopen_between hI {x} (openBall ρ x (δ / 3))
    isClosed_singleton (i7315_isOpen_openBall hρ x (δ / 3)) (by
      intro y hy
      rw [Set.mem_singleton_iff.1 hy]
      show ρ x x < δ / 3
      rw [hρ.1.1.1 x]
      linarith)
  refine ⟨W, hW, hxW (Set.mem_singleton x), fun y hy z hz => ?_⟩
  have hy' : ρ x y < δ / 3 := hWsub hy
  have hz' : ρ x z < δ / 3 := hWsub hz
  have htri := hρ.1.1.2.2.2 y x z
  have hsym := hρ.1.1.2.2.1 y x
  linarith

/-- Helper: a space with `Ind = 0` and a metric `ρ` has, for every `δ > 0`, a cover by pairwise disjoint
nonempty clopen sets of `ρ`-diameter below `δ`. -/
private lemma i7315_partition {Y : Type u} [TopologicalSpace Y]
    [TopologicalSpace.MetrizableSpace Y]
    (hI : Ind Y = ((0 : ℤ) : WithTop ℤ)) {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) {δ : ℝ}
    (hδ : 0 < δ) :
    ∃ 𝓥 : Set (Set Y), (∀ V ∈ 𝓥, IsOpen V) ∧ (∀ x, ∃ V ∈ 𝓥, x ∈ V) ∧
      𝓥.PairwiseDisjoint id ∧ (∀ V ∈ 𝓥, V.Nonempty) ∧
      (∀ V ∈ 𝓥, ∀ x ∈ V, ∀ z ∈ V, ρ x z < δ) := by
  have : ParacompactSpace Y := by
    let _ := TopologicalSpace.metrizableSpaceMetric Y
    exact inferInstance
  have hloc : ∀ x : Y, ∃ W : Set Y, IsClopen W ∧ x ∈ W ∧ ∀ y ∈ W, ∀ z ∈ W, ρ y z < δ :=
    fun x => i7315_small_clopen hI hρ hδ x
  choose W hWc hxW hWdiam using hloc
  have hWcov : (⋃ x, W x) = univ := eq_univ_of_forall fun y => mem_iUnion.2 ⟨y, hxW y⟩
  obtain ⟨v, hvo, hvcov, hvlf, hvW⟩ :=
    precise_refinement W (fun x => (hWc x).isOpen) hWcov
  obtain ⟨F, hFcov, hFcl, hFsub⟩ :=
    exists_iUnion_eq_closed_subset (u := v) hvo (fun x => hvlf.point_finite x) hvcov
  have hCex : ∀ j : Y, ∃ C : Set Y, IsClopen C ∧ F j ⊆ C ∧ C ⊆ v j :=
    fun j => i7315_clopen_between hI (F j) (v j) (hFcl j) (hvo j) (hFsub j)
  choose C hCc hFC hCv using hCex
  have hClf : LocallyFinite C := hvlf.subset hCv
  have hwf : WellFounded (@WellOrderingRel Y) := (@WellOrderingRel.isWellOrder Y).wf
  -- `D j` is the union of the clopen sets `C k` with `k` before `j` in a well-order.
  obtain ⟨D, hD⟩ : ∃ D : Y → Set Y,
      ∀ j, D j = ⋃ k : {k // WellOrderingRel k j}, C k.1 := ⟨_, fun j => rfl⟩
  have hDcl : ∀ j, IsClosed (D j) := fun j => by
    rw [hD j]
    exact LocallyFinite.isClosed_iUnion (hClf.comp_injective Subtype.val_injective)
      (fun k => (hCc k.1).isClosed)
  have hDop : ∀ j, IsOpen (D j) := fun j => by
    rw [hD j]
    exact isOpen_iUnion fun k => (hCc k.1).isOpen
  obtain ⟨V, hV⟩ : ∃ V : Y → Set Y, ∀ j, V j = C j ∩ (D j)ᶜ := ⟨_, fun j => rfl⟩
  have hVcl : ∀ j, IsClopen (V j) := fun j => by
    rw [hV j]
    exact (hCc j).inter (IsClopen.compl (⟨hDcl j, hDop j⟩ : IsClopen (D j)))
  have hVsub : ∀ j, V j ⊆ W j := fun j y hy => by
    have hy' := hy
    rw [hV j] at hy'
    exact hvW j (hCv j hy'.1)
  have hdisjkey : ∀ j k, WellOrderingRel k j → Disjoint (V j) (V k) := by
    intro j k hkj
    rw [Set.disjoint_left]
    intro x hxj hxk
    have hxk' : x ∈ C k := by
      have := hxk
      rw [hV k] at this
      exact this.1
    have hxj' : x ∈ C j ∩ (D j)ᶜ := by
      have := hxj
      rw [hV j] at this
      exact this
    exact hxj'.2 (by
      rw [hD j]
      exact mem_iUnion.2 ⟨⟨k, hkj⟩, hxk'⟩)
  have hcovV : ∀ x, ∃ j, x ∈ V j := by
    intro x
    obtain ⟨j0, hj0⟩ : ∃ j, x ∈ C j := by
      have hx : x ∈ ⋃ j, F j := by
        rw [hFcov]
        exact mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 hx
      exact ⟨j, hFC j hj⟩
    obtain ⟨j, hjS, hmin⟩ := hwf.has_min {j | x ∈ C j} ⟨j0, hj0⟩
    refine ⟨j, ?_⟩
    rw [hV j]
    refine ⟨hjS, fun hxD => ?_⟩
    rw [hD j] at hxD
    obtain ⟨k, hk⟩ := mem_iUnion.1 hxD
    exact hmin k.1 hk k.2
  refine ⟨{A | ∃ j, A = V j ∧ (V j).Nonempty}, ?_, ?_, ?_, ?_, ?_⟩
  · rintro A ⟨j, rfl, -⟩
    exact (hVcl j).isOpen
  · intro x
    obtain ⟨j, hj⟩ := hcovV x
    exact ⟨V j, ⟨j, rfl, ⟨x, hj⟩⟩, hj⟩
  · intro A hA B hB hAB
    obtain ⟨j, rfl, -⟩ := hA
    obtain ⟨k, rfl, -⟩ := hB
    show Disjoint (V j) (V k)
    rcases trichotomous_of WellOrderingRel j k with h | h | h
    · exact (hdisjkey k j h).symm
    · subst h
      exact absurd rfl hAB
    · exact hdisjkey j k h
  · rintro A ⟨j, rfl, hne⟩
    exact hne
  · rintro A ⟨j, rfl, -⟩ x hx z hz
    exact hWdiam j x (hVsub j hx) z (hVsub j hz)

/-- Helper: a family of pairwise disjoint nonempty open sets has cardinality at most the weight. -/
private lemma i7315_card_le_weight {Y : Type u} [TopologicalSpace Y] {m : Cardinal.{u}}
    (hw : weight Y ≤ m) (𝓥 : Set (Set Y)) (hopen : ∀ V ∈ 𝓥, IsOpen V)
    (hne : ∀ V ∈ 𝓥, V.Nonempty) (hdisj : 𝓥.PairwiseDisjoint id) : Cardinal.mk 𝓥 ≤ m := by
  obtain ⟨B, hB, hBm⟩ := weight_le_iff.1 hw
  have hex : ∀ V : ↥𝓥, ∃ W : Set Y, W ∈ B ∧ W ⊆ V.1 ∧ W.Nonempty := by
    intro V
    obtain ⟨p, hp⟩ := hne V.1 V.2
    obtain ⟨W, hWB, hpW, hWV⟩ :=
      (isBase_iff_forall_isNbhd.1 hB).2 p V.1 ⟨hopen V.1 V.2, hp⟩
    exact ⟨W, hWB, hWV, ⟨p, hpW⟩⟩
  choose b hbB hbV hbne using hex
  let g : ↥𝓥 → ↥B := fun V => ⟨b V, hbB V⟩
  have hinj : Function.Injective g := by
    intro V W h
    have hbeq : b V = b W := congrArg Subtype.val h
    by_contra hVW
    have hVW' : V.1 ≠ W.1 := fun h' => hVW (Subtype.ext h')
    have hd : Disjoint V.1 W.1 := hdisj V.2 W.2 hVW'
    obtain ⟨p, hp⟩ := hbne V
    have hpW : p ∈ W.1 := hbV W (hbeq ▸ hp)
    exact Set.disjoint_left.1 hd (hbV V hp) hpW
  calc Cardinal.mk 𝓥 ≤ Cardinal.mk B := Cardinal.mk_le_of_injective hinj
    _ ≤ m := hBm

/-- Helper: a pairwise disjoint family of clopen-like open pieces of cardinality at most the weight,
covering `Y`, with pieces of small `ρ`-diameter, labels `Y` by a continuous map to `D(m)` whose
fibres are contained in pieces. -/
private lemma i7315_labeling {Y : Type u} [TopologicalSpace Y] {m : Cardinal.{u}}
    (hw : weight Y ≤ m) (ρ : Y → Y → ℝ) (δ : ℝ) (𝓥 : Set (Set Y))
    (hopen : ∀ V ∈ 𝓥, IsOpen V) (hcov : ∀ x, ∃ V ∈ 𝓥, x ∈ V)
    (hdisj : 𝓥.PairwiseDisjoint id) (hne : ∀ V ∈ 𝓥, V.Nonempty)
    (hdiam : ∀ V ∈ 𝓥, ∀ x ∈ V, ∀ z ∈ V, ρ x z < δ) :
    ∃ G : Y → DiscreteSpace m, Continuous G ∧ ∀ x z, G x = G z → ρ x z < δ := by
  have hcard : Cardinal.mk 𝓥 ≤ m := i7315_card_le_weight hw 𝓥 hopen hne hdisj
  have hle : Cardinal.mk 𝓥 ≤ Cardinal.mk (DiscreteSpace m) := by
    rw [mk_discreteSpace]
    exact hcard
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  choose P hPmem hxP using hcov
  let G : Y → DiscreteSpace m := fun x => e ⟨P x, hPmem x⟩
  have key : ∀ x z, G x = G z ↔ ∃ V ∈ 𝓥, x ∈ V ∧ z ∈ V := by
    intro x z
    constructor
    · intro h
      have h2 : (⟨P x, hPmem x⟩ : ↥𝓥) = ⟨P z, hPmem z⟩ := e.injective h
      have h3 : P x = P z := congrArg Subtype.val h2
      exact ⟨P x, hPmem x, hxP x, h3 ▸ hxP z⟩
    · rintro ⟨V, hV, hxV, hzV⟩
      have hPx : P x = V := by
        by_contra hne'
        have hd : Disjoint (P x) V := hdisj (hPmem x) hV hne'
        exact Set.disjoint_left.1 hd (hxP x) hxV
      have hPz : P z = V := by
        by_contra hne'
        have hd : Disjoint (P z) V := hdisj (hPmem z) hV hne'
        exact Set.disjoint_left.1 hd (hxP z) hzV
      show e ⟨P x, hPmem x⟩ = e ⟨P z, hPmem z⟩
      congr 1
      exact Subtype.ext (hPx.trans hPz.symm)
  refine ⟨G, ?_, fun x z h => ?_⟩
  · apply IsLocallyConstant.continuous
    rw [IsLocallyConstant.iff_exists_open]
    intro x
    exact ⟨P x, hopen _ (hPmem x), hxP x, fun z hz => (key z x).2 ⟨P x, hPmem x, hz, hxP x⟩⟩
  · obtain ⟨V, hV, hxV, hzV⟩ := (key x z).1 h
    exact hdiam V hV x hxV z hzV

/-- Helper: for every `δ > 0`, a space with `Ind = 0`, weight `≤ m` and a metric `ρ` admits a
continuous map to `D(m)` whose fibres have `ρ`-diameter below `δ`. -/
private lemma i7315_fine_labeling {Y : Type u} [TopologicalSpace Y]
    [TopologicalSpace.MetrizableSpace Y] {m : Cardinal.{u}}
    (hI : Ind Y = ((0 : ℤ) : WithTop ℤ)) (hw : weight Y ≤ m) {ρ : Y → Y → ℝ}
    (hρ : IsMetricOn ρ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ G : Y → DiscreteSpace m, Continuous G ∧ ∀ x z, G x = G z → ρ x z < δ := by
  obtain ⟨𝓥, h1, h2, h3, h4, h5⟩ := i7315_partition hI hρ hδ
  exact i7315_labeling hw ρ δ 𝓥 h1 h2 h3 h4 h5

/-- Engelking 7.3.15. For every infinite cardinal `m`, the Baire space `B(m)` is universal, in the
sense of 2.3.D, for the metrizable spaces `X` with `Ind X = 0` and weight `w(X) = m`: it has these
properties itself, and every such space embeds in it. -/
theorem baireSpaceOfWeight_isUniversalFor_metrizable_Ind_zero_weight (m : Cardinal.{u})
    (hm : Cardinal.aleph0 ≤ m) :
    IsUniversalFor
      (fun (Y : Type u) [TopologicalSpace Y] =>
        IsMetrizable Y ∧ Ind Y = ((0 : ℤ) : WithTop ℤ) ∧ weight Y = m)
      (BaireSpaceOfWeight m) := by
  unfold IsUniversalFor
  refine ⟨⟨isMetrizable_nat_pi_discreteSpace m hm, Ind_baireSpaceOfWeight_eq_zero m hm, ?_⟩, ?_⟩
  · exact weight_baireSpace_eq hm (mk_discreteSpace m)
  · intro Y _ hP
    obtain ⟨hY, hI, hw⟩ := hP
    have : TopologicalSpace.MetrizableSpace Y := isMetrizable_iff_metrizableSpace.1 hY
    obtain ⟨ρ, hρ⟩ := hY
    have hF : ∀ i : ℕ, ∃ G : Y → DiscreteSpace m, Continuous G ∧
        ∀ x z, G x = G z → ρ x z < 1 / ((i : ℝ) + 1) :=
      fun i => i7315_fine_labeling hI hw.le hρ (by positivity)
    choose F hFc hFd using hF
    have hpos : ∀ x y, x ≠ y → 0 < ρ x y := by
      intro x y hxy
      rcases (hρ.1.1.2.1 x y).lt_or_eq with h | h
      · exact h
      · exact absurd (hρ.1.2 x y h.symm) hxy
    have hsep : FamilySeparatesPoints (Y := fun _ : ℕ => DiscreteSpace m) F := by
      intro x y hxy
      obtain ⟨i, hi⟩ := exists_nat_one_div_lt (hpos x y hxy)
      exact ⟨i, fun h => lt_asymm (hFd i x y h) hi⟩
    have hsepc : FamilySeparatesPointsAndClosedSets (Y := fun _ : ℕ => DiscreteSpace m) F := by
      intro x S hS hxS
      have hopen : @IsOpen Y (metricTopology ρ) Sᶜ := by
        rw [hρ.2]
        exact hS.isOpen_compl
      obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 hopen x hxS
      obtain ⟨i, hi⟩ := exists_nat_one_div_lt hr
      refine ⟨i, fun hmem => ?_⟩
      obtain ⟨b, hbmem, hbS⟩ :=
        mem_closure_iff.1 hmem {F i x} (isOpen_discrete _) (Set.mem_singleton _)
      obtain ⟨z, hz, hzb⟩ := hbS
      have hbx : b = F i x := Set.mem_singleton_iff.1 hbmem
      have hFzx : F i z = F i x := hzb.trans hbx
      have hd : ρ z x < 1 / ((i : ℝ) + 1) := hFd i z x hFzx
      have hd' : ρ x z < 1 / ((i : ℝ) + 1) := by
        rw [hρ.1.1.2.2.1 x z]
        exact hd
      exact hball z (lt_trans hd' hi) hz
    exact ⟨diagonalMap F, isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets
      (Y := fun _ : ℕ => DiscreteSpace m) F hFc hsep hsepc⟩

end Engelking
