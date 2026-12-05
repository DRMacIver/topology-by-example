import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_1.I1_1_15
import Engelking.Ch2.S2_1.I2_1_13
import Engelking.Ch2.S2_3.I2_3_13
import Engelking.Ch2.S2_3.I2_3_20
import Engelking.Ch4.S4_2.I4_2_4
import Engelking.Ch4.S4_1.I4_1_5
import Engelking.Ch4.S4_1.I4_1_12
import Engelking.Ch4.S4_4.I4_4_3
open Set Topology
namespace Engelking

universe u

/-! ### Helpers about the hedgehog and about pasting functions on a discrete family -/

/-- A hedgehog point determines its height and spine, unless both heights are `0`. -/
private theorem hedgehogPointJ_eq_iff (m : Cardinal.{u}) {s s' : m.out} {a b : unitInterval}
    (h : hedgehogPointJ m s a = hedgehogPointJ m s' b) :
    (a = 0 ∧ b = 0) ∨ (s = s' ∧ a = b) := by
  unfold hedgehogPointJ hedgehogPoint at h
  rcases Quotient.exact h with ⟨h1, h2⟩ | h3
  · exact Or.inl ⟨h1, h2⟩
  · exact Or.inr ⟨congrArg Prod.fst h3, congrArg Prod.snd h3⟩

/-- All hedgehog points of height `0` coincide (the centre). -/
private theorem hedgehogPointJ_zero (m : Cardinal.{u}) (s s' : m.out) :
    hedgehogPointJ m s 0 = hedgehogPointJ m s' 0 := by
  unfold hedgehogPointJ hedgehogPoint
  exact Quotient.sound (show (hedgehogSetoid m.out).r (s, 0) (s', 0) from Or.inl ⟨rfl, rfl⟩)

/-- The points of positive height on one spine form an open subset of the hedgehog. -/
private theorem isOpen_spinePos (m : Cardinal.{u}) (s : m.out) :
    IsOpen {y : Hedgehog m | ∃ h : unitInterval, 0 < (h : ℝ) ∧ y = hedgehogPointJ m s h} := by
  refine (isOpen_metricTopology_iff (ρ := hedgehogMetricJ m)).2 ?_
  rintro y ⟨h, hh, rfl⟩
  refine ⟨(h : ℝ), hh, ?_⟩
  intro z hz
  obtain ⟨p, rfl⟩ := Quotient.exists_rep z
  change hedgehogMetric m.out (Quotient.mk _ (s, h)) (Quotient.mk _ p) < (h : ℝ) at hz
  rw [hedgehogMetric_mk] at hz
  by_cases hs : s = p.1
  · rw [hedgehogDist_of_eq (show (s, h).1 = p.1 from hs)] at hz
    dsimp only at hz
    have h1 := (abs_lt.1 hz).2
    refine ⟨p.2, ?_, ?_⟩
    · show (0 : ℝ) < (p.2 : ℝ)
      linarith
    · show Quotient.mk _ p = Quotient.mk _ (s, p.2)
      exact congrArg (Quotient.mk _) (Prod.ext hs.symm rfl)
  · rw [hedgehogDist_of_ne (show (s, h).1 ≠ p.1 from hs)] at hz
    dsimp only at hz
    exfalso
    linarith [(p.2).2.1]

/-- A family `𝓖` of sets is *locally discrete*: every point has an open neighbourhood meeting at
most one member of `𝓖`. -/
private def LocallyDiscrete {Y : Type u} [TopologicalSpace Y] (𝓖 : Set (Set Y)) : Prop :=
  ∀ x : Y, ∃ W : Set Y, IsOpen W ∧ x ∈ W ∧
    ∀ A ∈ 𝓖, ∀ B ∈ 𝓖, (W ∩ A).Nonempty → (W ∩ B).Nonempty → A = B

private theorem locallyDiscrete_of_discreteSet {Y : Type u} [TopologicalSpace Y] {𝓕 : Set (Set Y)}
    (h : DiscreteSet 𝓕) : LocallyDiscrete 𝓕 := by
  intro x
  obtain ⟨V, hV, hsub⟩ := h x
  refine ⟨V, hV.1, hV.2, fun A hA B hB hAV hBV => ?_⟩
  have := hsub (show (⟨A, hA⟩ : 𝓕) ∈ {s : 𝓕 | (V ∩ (s : Set Y)).Nonempty} from hAV)
    (show (⟨B, hB⟩ : 𝓕) ∈ {s : 𝓕 | (V ∩ (s : Set Y)).Nonempty} from hBV)
  exact congrArg Subtype.val this

private theorem LocallyDiscrete.mono {Y : Type u} [TopologicalSpace Y] {𝓖 𝓖' : Set (Set Y)}
    (h : LocallyDiscrete 𝓖) (hsub : 𝓖' ⊆ 𝓖) : LocallyDiscrete 𝓖' := by
  intro x
  obtain ⟨W, hW, hxW, hs⟩ := h x
  exact ⟨W, hW, hxW, fun A hA B hB => hs A (hsub hA) B (hsub hB)⟩

/-- The pasted cover of a locally discrete family: the closures of its members, together with
the complement of their union (indexed by `none`). -/
private def pasteSet {Y : Type u} [TopologicalSpace Y] (𝓖 : Set (Set Y)) : Option 𝓖 → Set Y
  | none => (⋃₀ 𝓖)ᶜ
  | some A => closure (A : Set Y)

/-- The maps on the pasted cover: the spine map on the closure of a member, the centre on the
complement of the union. -/
private noncomputable def pasteMap {Y : Type u} [TopologicalSpace Y] (m : Cardinal.{u})
    (ι : Set Y → m.out) (gA : Set Y → Y → unitInterval) (s0 : m.out) (𝓖 : Set (Set Y)) :
    (o : Option 𝓖) → pasteSet 𝓖 o → Hedgehog m
  | none, _ => hedgehogPointJ m s0 0
  | some A, x => hedgehogPointJ m (ι A) (gA A x.1)

/-- Pasting over a locally discrete family of open sets, each the non-zero set of a continuous
function. -/
private theorem exists_pasting {Y : Type u} [TopologicalSpace Y] (hY : IsMetrizable Y)
    (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (s0 : m.out) (ι : Set Y → m.out)
    (𝓖 : Set (Set Y)) (hopen : ∀ A ∈ 𝓖, IsOpen A) (hloc : LocallyDiscrete 𝓖)
    (hι : Set.InjOn ι 𝓖) :
    ∃ g : Y → Hedgehog m, Continuous g ∧
      ∀ A ∈ 𝓖, ∀ x ∈ A, ∀ F : Set Y, Disjoint A F → g x ∉ closure (g '' F) := by
  classical
  have hfun : ∀ A ∈ 𝓖, ∃ g : Y → unitInterval, Continuous g ∧ A = {y | g y ≠ 0} := by
    intro A hA
    obtain ⟨g, hg, hgA⟩ :=
      isFunctionallyClosed_of_isClosed_of_isMetrizable hY (hopen A hA).isClosed_compl
    refine ⟨g, hg, ?_⟩
    ext y
    show y ∈ A ↔ g y ≠ 0
    have h := Set.ext_iff.1 hgA y
    simp only [mem_compl_iff, mem_preimage, mem_singleton_iff] at h
    constructor
    · intro hy hg0
      exact h.2 hg0 hy
    · intro hne
      by_contra hy
      exact hne (h.1 hy)
  choose! gA hgAc hgAeq using hfun
  have key0 : ∀ A ∈ 𝓖, ∀ x, x ∉ A → gA A x = 0 := by
    intro A hA x hx
    by_contra hne
    apply hx
    rw [hgAeq A hA]
    exact hne
  have keyp : ∀ A ∈ 𝓖, ∀ x ∈ A, gA A x ≠ 0 := by
    intro A hA x hx
    rw [hgAeq A hA] at hx
    exact hx
  have hcov : IsCover (pasteSet 𝓖) := by
    unfold IsCover
    apply Set.eq_univ_of_forall
    intro x
    by_cases hx : x ∈ ⋃₀ 𝓖
    · obtain ⟨A, hA, hxA⟩ := Set.mem_sUnion.1 hx
      exact Set.mem_iUnion.2 ⟨some ⟨A, hA⟩, subset_closure hxA⟩
    · exact Set.mem_iUnion.2 ⟨none, hx⟩
  have hclosed : ∀ o, IsClosed (pasteSet 𝓖 o) := by
    intro o
    cases o with
    | none => exact (isOpen_sUnion fun A hA => hopen A hA).isClosed_compl
    | some A => exact isClosed_closure
  have hcc : IsClosedCover (pasteSet 𝓖) := ⟨hcov, hclosed⟩
  have hlf : LocallyFiniteFamily (pasteSet 𝓖) := by
    unfold LocallyFiniteFamily
    intro x
    obtain ⟨W, hW, hxW, hWsub⟩ := hloc x
    refine ⟨W, ⟨hW, hxW⟩, ?_⟩
    have hT : {A : 𝓖 | (W ∩ (A : Set Y)).Nonempty}.Finite := by
      apply Set.Subsingleton.finite
      intro A hA B hB
      exact Subtype.ext (hWsub A.1 A.2 B.1 B.2 hA hB)
    refine ((hT.image some).insert none).subset ?_
    rintro (_ | A) hmem
    · exact Set.mem_insert _ _
    · obtain ⟨y, hyW, hy⟩ := hmem
      have hAW : (W ∩ (A : Set Y)).Nonempty := mem_closure_iff.1 hy W hW hyW
      exact Set.mem_insert_of_mem _ ⟨A, hAW, rfl⟩
  have hpc : ∀ o, Continuous (pasteMap m ι gA s0 𝓖 o) := by
    intro o
    cases o with
    | none => exact continuous_const
    | some A =>
      exact (hedgehogPoint_isEmbedding m hm (ι A.1)).continuous.comp
        ((hgAc A.1 A.2).comp continuous_subtype_val)
  have hcompat : AreCompatible (pasteSet 𝓖) (pasteMap m ι gA s0 𝓖) := by
    unfold AreCompatible
    intro o₁ o₂ x h₁ h₂
    cases o₁ with
    | none =>
      cases o₂ with
      | none => rfl
      | some B =>
        have h₁' : x ∉ ⋃₀ 𝓖 := h₁
        have hxB : x ∉ B.1 := fun hxB => h₁' (Set.mem_sUnion.2 ⟨B.1, B.2, hxB⟩)
        show hedgehogPointJ m s0 0 = hedgehogPointJ m (ι B.1) (gA B.1 x)
        rw [key0 B.1 B.2 x hxB]
        exact hedgehogPointJ_zero m _ _
    | some A =>
      cases o₂ with
      | none =>
        have h₂' : x ∉ ⋃₀ 𝓖 := h₂
        have hxA : x ∉ A.1 := fun hxA => h₂' (Set.mem_sUnion.2 ⟨A.1, A.2, hxA⟩)
        show hedgehogPointJ m (ι A.1) (gA A.1 x) = hedgehogPointJ m s0 0
        rw [key0 A.1 A.2 x hxA]
        exact hedgehogPointJ_zero m _ _
      | some B =>
        by_cases hAB : A = B
        · subst hAB
          rfl
        · exfalso
          obtain ⟨W, hW, hxW, hWsub⟩ := hloc x
          have hA' : (W ∩ (A : Set Y)).Nonempty := mem_closure_iff.1 h₁ W hW hxW
          have hB' : (W ∩ (B : Set Y)).Nonempty := mem_closure_iff.1 h₂ W hW hxW
          exact hAB (Subtype.ext (hWsub A.1 A.2 B.1 B.2 hA' hB'))
  obtain ⟨g, hcomb, hgc⟩ := exists_continuous_isCombination_of_locallyFinite_closedCover
    hcc hlf (pasteMap m ι gA s0 𝓖) hpc hcompat
  refine ⟨g, hgc, ?_⟩
  intro A hA x hx F hdisj hcl
  have hgx : g x = hedgehogPointJ m (ι A) (gA A x) :=
    hcomb (some ⟨A, hA⟩) ⟨x, subset_closure hx⟩
  have hpos : (0 : ℝ) < (gA A x : ℝ) := by
    rcases lt_or_eq_of_le (gA A x).2.1 with h | h
    · exact h
    · exact absurd (Subtype.ext h.symm) (keyp A hA x hx)
  have hgO : g x ∈ {y : Hedgehog m | ∃ h : unitInterval, 0 < (h : ℝ) ∧
      y = hedgehogPointJ m (ι A) h} :=
    ⟨gA A x, hpos, hgx⟩
  obtain ⟨y, hyO, w, hwF, rfl⟩ := mem_closure_iff.1 hcl _ (isOpen_spinePos m (ι A)) hgO
  obtain ⟨h, hh, hyeq⟩ := hyO
  by_cases hw : w ∈ ⋃₀ 𝓖
  · obtain ⟨B, hB, hwB⟩ := Set.mem_sUnion.1 hw
    have hgw : g w = hedgehogPointJ m (ι B) (gA B w) :=
      hcomb (some ⟨B, hB⟩) ⟨w, subset_closure hwB⟩
    rcases hedgehogPointJ_eq_iff m (hgw.symm.trans hyeq) with ⟨h1, _⟩ | ⟨hs, _⟩
    · exact keyp B hB w hwB h1
    · have hBA : B = A := hι hB hA hs
      rw [hBA] at hwB
      exact Set.disjoint_left.1 hdisj hwB hwF
  · have hgw : g w = hedgehogPointJ m s0 0 := hcomb none ⟨w, hw⟩
    have hh0 : h = 0 := by
      rcases hedgehogPointJ_eq_iff m (hgw.symm.trans hyeq) with ⟨_, h2⟩ | ⟨_, h2⟩
      · exact h2
      · exact h2.symm
    rw [hh0] at hh
    simp at hh

/-- The family of pasted maps for a locally discrete family, as in the book's proof of 4.4.9. -/
private theorem exists_family_nat (Y : Type u) [TopologicalSpace Y] (m : Cardinal.{u})
    (hm : Cardinal.aleph0 ≤ m) (hY : IsMetrizable Y) (hw : weight Y ≤ m) :
    ∃ f : ℕ → Y → Hedgehog m, (∀ n, Continuous (f n)) ∧
      ∀ (x : Y) (F : Set Y), IsClosed F → x ∉ F → ∃ n, f n x ∉ closure (f n '' F) := by
  classical
  obtain ⟨B, hBbase, hBsd⟩ := exists_isBase_isSigmaDiscreteSet_of_isMetrizable Y hY
  obtain ⟨B₀, hB₀base, hB₀card, hB₀sub⟩ := exists_isBase_subset_card_le_of_weight_le hw hBbase
  obtain ⟨Fam, hFamD, hBeq⟩ := hBsd
  have hB₀ub : ∀ A ∈ B₀, ∃ n, A ∈ Fam n := by
    intro A hA
    have hAB : A ∈ B := hB₀sub hA
    rw [hBeq] at hAB
    exact Set.mem_iUnion.1 hAB
  have hm0 : m ≠ 0 := (Cardinal.aleph0_pos.trans_le hm).ne'
  obtain ⟨s0⟩ : Nonempty m.out := Cardinal.mk_ne_zero_iff.1 (by rw [Cardinal.mk_out]; exact hm0)
  obtain ⟨eι⟩ := (Cardinal.le_def B₀ m.out).1 (by rw [Cardinal.mk_out]; exact hB₀card)
  obtain ⟨ι, hιdef⟩ : ∃ ι : Set Y → m.out, ∀ A (hA : A ∈ B₀), ι A = eι ⟨A, hA⟩ :=
    ⟨fun A => if h : A ∈ B₀ then eι ⟨A, h⟩ else s0, fun A hA => by simp [hA]⟩
  have hι : Set.InjOn ι B₀ := by
    intro A hA A' hA' hAA'
    rw [hιdef A hA, hιdef A' hA'] at hAA'
    exact congrArg Subtype.val (eι.injective hAA')
  have hper : ∀ n, ∃ g : Y → Hedgehog m, Continuous g ∧
      ∀ A ∈ B₀ ∩ Fam n, ∀ x ∈ A, ∀ F : Set Y, Disjoint A F → g x ∉ closure (g '' F) := by
    intro n
    exact exists_pasting hY m hm s0 ι (B₀ ∩ Fam n) (fun A hA => hB₀base.1 A hA.1)
      ((locallyDiscrete_of_discreteSet (hFamD n)).mono Set.inter_subset_right)
      (hι.mono Set.inter_subset_left)
  choose g hgc hgsep using hper
  refine ⟨g, hgc, ?_⟩
  intro x F hF hxF
  obtain ⟨U, hU, hxU, hUF⟩ :=
    (isBase_iff_forall_isNbhd.1 hB₀base).2 x Fᶜ ⟨hF.isOpen_compl, hxF⟩
  obtain ⟨n, hn⟩ := hB₀ub U hU
  exact ⟨n, hgsep n U ⟨hU, hn⟩ x hxU F (Set.disjoint_left.2 fun y hyU hyF => hUF hyU hyF)⟩

/-- A metrizable space of weight at most `m` embeds into `[J(m)]^{ℵ₀}`. -/
private theorem isEmbeddableIn_power_of (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (Y : Type u) [TopologicalSpace Y] (hY : IsMetrizable Y) (hw : weight Y ≤ m) :
    IsEmbeddableIn Y (Power (Hedgehog m) Cardinal.aleph0) := by
  obtain ⟨f, hfc, hsep⟩ := exists_family_nat Y m hm hY hw
  have hmet : TopologicalSpace.MetrizableSpace Y := isMetrizable_iff_metrizableSpace.1 hY
  have : T1Space Y := inferInstance
  have : Infinite Cardinal.aleph0.out := Cardinal.infinite_iff.2 (Cardinal.mk_out _).ge
  obtain ⟨π, hπ⟩ : ∃ π : Cardinal.aleph0.out → ℕ, ∀ n, π (Infinite.natEmbedding _ n) = n :=
    ⟨Function.invFun (Infinite.natEmbedding _),
      fun n => Function.leftInverse_invFun (Infinite.natEmbedding _).injective n⟩
  have hsepc : ∀ (x : Y) (F : Set Y), IsClosed F → x ∉ F →
      ∃ s : Cardinal.aleph0.out, f (π s) x ∉ closure (f (π s) '' F) := by
    intro x F hF hx
    obtain ⟨n, hn⟩ := hsep x F hF hx
    refine ⟨Infinite.natEmbedding _ n, ?_⟩
    rw [hπ]
    exact hn
  have hsepp : ∀ x y : Y, x ≠ y → ∃ s : Cardinal.aleph0.out, f (π s) x ≠ f (π s) y := by
    intro x y hxy
    obtain ⟨s, hs⟩ := hsepc x {y} isClosed_singleton (fun h => hxy (Set.mem_singleton_iff.1 h))
    exact ⟨s, fun heq => hs (by rw [heq]; exact subset_closure (mem_image_of_mem _ rfl))⟩
  exact ⟨diagonalMap (fun s : Cardinal.aleph0.out => f (π s)),
    isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets
      (fun s : Cardinal.aleph0.out => f (π s)) (fun s => hfc (π s)) hsepp hsepc⟩

/-- Engelking 2.3.13-style bound: an embedding does not increase the weight. -/
private theorem weight_le_of_isEmbedding_aux {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

private theorem isMetrizable_hedgehog' (m : Cardinal.{u}) : IsMetrizable (Hedgehog m) :=
  ⟨hedgehogMetricJ m, isMetric_hedgehogMetric m.out, (topology_hedgehog m).symm⟩

/-! ### The three statements of 4.4.9 -/

/-- Engelking 4.4.9. For an infinite cardinal `m`, the countable power `[J(m)]^{ℵ₀}` of the hedgehog
`J(m)` is a metrizable space of weight `m`. -/
theorem isMetrizable_power_hedgehog_aleph0 (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsMetrizable (Power (Hedgehog m) Cardinal.aleph0) := by
  have _unused := hm
  have hcount : Countable Cardinal.aleph0.out := Cardinal.mk_le_aleph0_iff.1 (Cardinal.mk_out _).le
  obtain ⟨s0⟩ : Nonempty m.out :=
    Cardinal.mk_ne_zero_iff.1 (by
      rw [Cardinal.mk_out]
      exact (Cardinal.aleph0_pos.trans_le hm).ne')
  exact (isMetrizable_pi_iff (fun _ : Cardinal.aleph0.out => ⟨hedgehogPointJ m s0 0⟩)).2
    ⟨fun _ => isMetrizable_hedgehog' m, Set.univ, Set.countable_univ,
      fun s hs => absurd (Set.mem_univ s) hs⟩

/-- Engelking 4.4.9. For an infinite cardinal `m`, the countable power `[J(m)]^{ℵ₀}` of the hedgehog
`J(m)` has weight `m`. -/
theorem weight_power_hedgehog_aleph0 (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    weight (Power (Hedgehog m) Cardinal.aleph0) = m := by
  apply le_antisymm
  · exact weight_pi_le_of_forall_weight_le (X := fun _ : Cardinal.aleph0.out => Hedgehog m) hm
      (fun _ => (weight_hedgehog_eq m hm).le) (by rw [Cardinal.mk_out]; exact hm)
  · obtain ⟨f, hf⟩ := isEmbeddableIn_power_of m hm (Hedgehog m) (isMetrizable_hedgehog' m)
      (weight_hedgehog_eq m hm).le
    exact (weight_hedgehog_eq m hm).ge.trans (weight_le_of_isEmbedding_aux hf)

/-- Engelking 4.4.9. For an infinite cardinal `m`, the countable power `[J(m)]^{ℵ₀}` of the hedgehog
`J(m)` is universal for the metrizable spaces of weight `m`: it is itself such a space, and every
metrizable space of weight `m` embeds in it. -/
theorem isUniversalFor_metrizable_weight_power_hedgehog_aleph0 (m : Cardinal.{u})
    (hm : Cardinal.aleph0 ≤ m) :
    IsUniversalFor (fun (Y : Type u) [TopologicalSpace Y] => IsMetrizable Y ∧ weight Y = m)
      (Power (Hedgehog m) Cardinal.aleph0) := by
  refine ⟨⟨isMetrizable_power_hedgehog_aleph0 m hm, weight_power_hedgehog_aleph0 m hm⟩, ?_⟩
  intro Y _ hY
  exact isEmbeddableIn_power_of m hm Y hY.1 hY.2.le

end Engelking
