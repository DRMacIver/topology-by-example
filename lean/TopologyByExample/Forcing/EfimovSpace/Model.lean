/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Internal
public import TopologyByExample.Forcing.EfimovSpace.Separate
public import TopologyByExample.Forcing.EfimovTree.Refl
public import TopologyByExample.Forcing.Model.Elements

/-!
# The last model has a system of nodes with refinements

The nodes of the last model of the iteration for the independent splitting principle, with the
numbering and the reals of the iteration and with the stages at which the nodes appear, satisfy the
internal form of the two facts about families and sequences:

* `IsBook.refinedSplittingIn`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs EfimovTree

variable {M : CTM.{u}}

/-! ### Rows and nodes -/

section Rows

variable {N : Set ZFSet.{u}} [TransitiveModel N]
  {Z A f H I d c g i a b q x δ γ τ 𝒦 n s : ZFSet.{u}}

/-- The branch with number `x` of `Z`. -/
@[expose] noncomputable def row (N : Set ZFSet.{u}) [TransitiveModel N] (Z x : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun ξ ↦ ZFSet.pair x ξ ∈ Z) (aleph1In N)

theorem mem_row : a ∈ row N Z x ↔ a ∈ aleph1In N ∧ ZFSet.pair x a ∈ Z := ZFSet.mem_sep

theorem row_mem (hZ : Z ∈ N) (hx : x ∈ N) : row N Z x ∈ N :=
  sep_mem_of_definable (by tvdef) aleph1In_mem

theorem rowCut_iff (ha : a ∈ aleph1In N) : RowCut Z x a s ↔ s = row N Z x ∩ a := by
  constructor
  · rintro ⟨h₁, h₂⟩
    ext z
    rw [ZFSet.mem_inter, mem_row]
    exact ⟨fun hz ↦ ⟨⟨mem_aleph1_trans (h₁ hz) ha, (h₂ z (h₁ hz)).mp hz⟩, h₁ hz⟩, fun hz ↦
      (h₂ z hz.2).mpr hz.1.2⟩
  · rintro rfl
    refine ⟨fun z hz ↦ (ZFSet.mem_inter.mp hz).2, fun z hz ↦ ?_⟩
    rw [ZFSet.mem_inter, mem_row]
    exact ⟨fun h ↦ h.1.2, fun h ↦ ⟨⟨mem_aleph1_trans hz ha, h⟩, hz⟩⟩

variable (hN : M.carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier)

include hN h1 in
/-- The sides at a node which avoids one side. -/
private theorem avoidsAt_iff {w' : ZFSet.{u}} (hw : w' = ZFSet.omega)
    (hI : IsNumbering (aleph1In M.carrier) I) (hIN : I ∈ N) (hg : g ∈ N) (hd : d ∈ N) (hc : c ∈ N)
    (hZ : Z ∈ N) (hx : x ∈ N) (ha : a ∈ aleph1In N) (hq : q ∈ a) :
    AvoidsAt N w' I (sideTriples M N I d c g) Z x a n i q ↔
      EfimovTree.Avoids M I d c g (row N Z x ∩ a) a n i q := by
  subst hw
  have hs := inter_mem (row_mem hZ hx) (trans aleph1In_mem ha)
  obtain ⟨C, -, hC⟩ := exists_along hN h1 hIN hg hd hc hs
  have h₁ {m : ZFSet.{u}} := isLevel_iff_levelAt hN h1 hI hIN hg hd hc ha hs hC (e := q) (n := m)
  have h₂ := tr_sideTriples hN h1 hI hIN hg hd hc ha hs hq hC
  rw [inter_eq_self zfInter_subset_right] at h₁ h₂
  have h₃ : (∃ z ∈ i, z = ∅) ↔ ∅ ∈ i := ⟨fun ⟨_, h, h'⟩ ↦ h' ▸ h, fun h ↦ ⟨_, h, rfl⟩⟩
  rw [avoids_iff hI hC (h1 ▸ ha) hq]
  constructor
  · intro h m hm hl hn
    have := h _ hs ((rowCut_iff ha).mpr rfl) m hm (h₁.mpr hl) hn
    rwa [h₂, h₃] at this
  · rintro h s - hs' m hm hl hn
    obtain rfl := (rowCut_iff ha).mp hs'
    rw [h₂, h₃]
    exact h m hm (h₁.mp hl) hn

include hN h1 in
/-- A node which splits a set of places. -/
private theorem splitsAt_of_splits
    (hI : IsNumbering (aleph1In M.carrier) I) (hIN : I ∈ N) (hg : g ∈ N) (hd : d ∈ N) (hc : c ∈ N)
    (hZ : Z ∈ N) (hH : H ∈ N) (hx : x ∈ N) (hb : b ∈ aleph1In N)
    (h : Splits M I d c g (row N Z x ∩ b) b (ZFSet.pair x · ∈ H)) :
    SplitsAt N ZFSet.omega I (sideTriples M N I d c g) Z H x b := by
  intro s _ hs' hinf
  obtain rfl := (rowCut_iff hb).mp hs'
  have hs := inter_mem (row_mem hZ hx) (trans aleph1In_mem hb)
  obtain ⟨C, -, hC⟩ := exists_along hN h1 hIN hg hd hc hs
  have h₁ {q m : ZFSet.{u}} := isLevel_iff_levelAt hN h1 hI hIN hg hd hc hb hs hC (e := q) (n := m)
  have h₂ {q : ZFSet.{u}} (hq : q ∈ b) := tr_sideTriples hN h1 hI hIN hg hd hc hb hs hq hC
  rw [inter_eq_self zfInter_subset_right] at h₁
  simp only [inter_eq_self zfInter_subset_right] at h₂
  have hbo : b.IsOrdinal := isOrdinal_aleph1In.mem hb
  have hqb {q m : ZFSet.{u}} (hl : LevelAt I C (row N Z x ∩ b) b q m) : q ∈ b := by
    obtain ⟨c, hc, -, h, -⟩ := hl
    exact h.elim (· ▸ hc) fun h ↦ hbo.isTransitive _ hc h.1
  intro i _ k hk
  obtain ⟨L, hL, hl⟩ := h C hC (fun j hj ↦ by
    obtain ⟨L, -, hL, hl⟩ := hinf j hj
    refine ⟨L, hL, fun q hq ↦ ?_⟩
    obtain ⟨m, hm, hjm, h⟩ := hl q hq
    exact ⟨m, hm, hjm, h₁.mp h⟩) (∃ z ∈ i, z = ∅) k hk
  refine ⟨L, (of_pair_mem (trans hH hL)).2, hL, fun q hq ↦ ?_⟩
  obtain ⟨⟨m, hm, hkm, h⟩, hp⟩ := hl q hq
  exact ⟨⟨m, hm, hkm, h₁.mpr h⟩, (h₂ (hqb h)).trans hp⟩

/-! ### The code of a family -/

/-- Test data use the same cut and the same finite subsets whenever the ordinals agree. -/
private theorem isTests_iff {T : Set ZFSet.{u}} [TransitiveModel T] (h : aleph1In T = aleph1In N)
    (hK : 𝒦 ∈ T) : TestDataAt T ZFSet.omega (aleph1In T) δ τ 𝒦 ↔ IsTests N δ τ 𝒦 := by
  rw [h]
  constructor
  · intro hd
    refine ⟨hd.cut, hd.subset, hd.cases.imp_right fun ⟨ht, hδ, _, hu⟩ ↦
      ⟨ht, hδ, fun L hL ↦ ?_, hu⟩⟩
    obtain ⟨hs, hf⟩ := hd.finite hK hL
    exact (mem_finSubsetsIn_iff aleph1In_mem).mpr ⟨hs, hf.finite⟩
  · intro hd
    refine ⟨hd.cut, hd.subset, hd.cases.imp_right fun ⟨ht, hδ, hU⟩ ↦
      ⟨ht, hδ, fun L hL ↦ ?_, hU.exists_above⟩⟩
    obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff aleph1In_mem).mp (hd.finite hL)
    exact ⟨hs, (isFiniteIn_iff_exists_hasInjectionIn_omega (trans hK hL)).mp
      (isFiniteIn_of_finite (trans hK hL) hf)⟩

private theorem exists_family (hA : A ∈ N) (hZ : Z ∈ N) (hf : f ∈ N)
    (hγ : γ ∈ aleph1In N) (hδ : δ = aleph1In N ∨ δ ∈ aleph1In N)
    (hF : IsFam N (aleph1In N) δ γ A f τ Z) :
    ∃ φ, IsFamily N δ γ φ ∧ dom φ = A ∧ ∀ x s a, Member φ x s a ↔ x ∈ A ∧ a ∈ aleph1In N ∧
      ZFSet.pair x a ∈ f ∧ s = row N Z x ∩ a := by
  have hO := aleph1In_mem (M := N)
  have hP := powersetIn_mem hO
  have hAO := hF.stationary.1
  let B := ZFSet.prod (powersetIn N (aleph1In N)) (aleph1In N)
  let R (x p : ZFSet.{u}) := ∃ s ∈ powersetIn N (aleph1In N), ∃ a ∈ aleph1In N,
    p = ZFSet.pair s a ∧ RowCut Z x a s ∧ ZFSet.pair x a ∈ f
  have hφ : ZFSet.pairSep R A B ∈ N := by
    refine pairSep_mem (P := R) ?_ hA (prod_mem hP hO)
    unfold R RowCut
    generalize powersetIn N (aleph1In N) = P, aleph1In N = O at *
    tvdef
  have hm (x s a : ZFSet.{u}) : Member (ZFSet.pairSep R A B) x s a ↔ x ∈ A ∧
      a ∈ aleph1In N ∧ ZFSet.pair x a ∈ f ∧ s = row N Z x ∩ a := by
    refine pair_mem_pairSep.trans ⟨?_, ?_⟩
    · rintro ⟨hx, -, s', -, a', ha, he, h₁, h₂⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hx, ha, h₂, (rowCut_iff ha).mp h₁⟩
    · rintro ⟨hx, ha, h₂, rfl⟩
      have hs : row N Z x ∩ a ∈ powersetIn N (aleph1In N) := (mem_powersetIn hO).mpr
        ⟨inter_mem (row_mem hZ (trans hA hx)) (trans hO ha), fun z hz ↦
          mem_aleph1_trans (zfInter_subset_right hz) ha⟩
      exact ⟨hx, ZFSet.pair_mem_prod.mpr ⟨hs, ha⟩, _, hs, a, ha, rfl, (rowCut_iff ha).mpr rfl, h₂⟩
  have hform (x p : ZFSet.{u}) (h : ZFSet.pair x p ∈ ZFSet.pairSep R A B) :
      ∃ s a, p = ZFSet.pair s a ∧ x ∈ A ∧ a ∈ aleph1In N ∧
        ZFSet.pair x a ∈ f ∧ s = row N Z x ∩ a := by
    obtain ⟨-, -, s, -, a, -, rfl, -⟩ := pair_mem_pairSep.mp h
    exact ⟨s, a, rfl, (hm x s a).mp h⟩
  refine ⟨_, ⟨hφ, fun x p q hp hq ↦ ?_, fun x p hp ↦ ?_, ZFSet.mem_insert_iff.mpr hδ, hγ⟩, ?_, hm⟩
  · obtain ⟨s, a, rfl, hx, ha, h₁, rfl⟩ := hform x p hp
    obtain ⟨s', a', rfl, -, ha', h₁', rfl⟩ := hform x q hq
    obtain ⟨a₀, -, -, h₃⟩ := hF.lengths x (hAO hx)
    rw [h₃ a ha h₁, h₃ a' ha' h₁']
  · obtain ⟨s, a, rfl, hx, ha, h₁, rfl⟩ := hform x p hp
    refine ⟨hAO hx, _, inter_mem (row_mem hZ (trans hA hx)) (trans hO ha), a, ha, rfl,
      zfInter_subset_right, hF.above x hx a ha h₁, hF.bounded.imp_right fun h z hz ↦
      h x hx a ha h₁ z hz⟩
  · ext x
    refine mem_dom.trans ⟨fun ⟨p, hp⟩ ↦ (pair_mem_pairSep.mp hp).1, fun hx ↦ ?_⟩
    obtain ⟨a, ha, h₁, -⟩ := hF.lengths x (hAO hx)
    exact ⟨_, (hm x _ a).mpr ⟨hx, ha, h₁, rfl⟩⟩

end Rows

/-! ### The last model -/

section Last

variable {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
  {I d c Z Y A f δ γ τ 𝒦 n i : ZFSet.{u}}

/-- The stages of the nodes. -/
@[expose] noncomputable def stages (hG : IsGeneric (B.poset B.index_top) G) : ZFSet.{u} :=
  ZFSet.pairSep (fun s ρ ↦ HasLevel hG ρ s)
    (powersetIn (St hG B.index_top) (aleph1In (St hG B.index_top))) (aleph2In M.carrier)

variable (hG : IsGeneric (B.poset B.index_top) G)

theorem stages_mem : stages hG ∈ St hG B.index_top :=
  pairSep_mem (P := fun s ρ ↦ HasLevel hG ρ s) (by
      have h := definable_hasLevel hG
      tvdef [h])
    (powersetIn_mem aleph1In_mem) (ground_subset hG B.index_top aleph2In_mem)

private theorem mem_stages {s ρ : ZFSet.{u}} : ZFSet.pair s ρ ∈ stages hG ↔
    s ∈ powersetIn (St hG B.index_top) (aleph1In (St hG B.index_top)) ∧
      ρ ∈ aleph2In M.carrier ∧ HasLevel hG ρ s :=
  pair_mem_pairSep

theorem stages_unique {s ρ σ : ZFSet.{u}} (h : ZFSet.pair s ρ ∈ stages hG)
    (h' : ZFSet.pair s σ ∈ stages hG) : ρ = σ :=
  let ⟨_, h₁, h₂⟩ := (mem_stages hG).mp h
  let ⟨_, h₃, h₄⟩ := (mem_stages hG).mp h'
  h₂.unique hG (B.index_lt h₁) (B.index_lt h₃) h₄

theorem exists_refines [Book.Ccc B]
    (hM : IsNodeModel hG I d c) (hδ : δ = aleph1In (St hG B.index_top) ∨
      δ ∈ aleph1In (St hG B.index_top))
    (hγ : γ ∈ aleph1In (St hG B.index_top)) (hn : n ∈ ZFSet.omega.{u})
    (hA : A ∈ St hG B.index_top) (hZ : Z ∈ St hG B.index_top) (hf : f ∈ St hG B.index_top)
    (hK : 𝒦 ∈ St hG B.index_top)
    (hF : IsFam (St hG B.index_top) (aleph1In (St hG B.index_top)) δ γ A f τ Z)
    (hd : TestDataAt (St hG B.index_top) ZFSet.omega (aleph1In (St hG B.index_top)) δ τ 𝒦)
    (hbad : ∀ x ∈ A, ∀ L ∈ St hG B.index_top, TestAt τ A Z 𝒦 x L →
      ∀ a ∈ aleph1In (St hG B.index_top), ZFSet.pair x a ∈ f →
        ∃ q ∈ L, AvoidsAt (St hG B.index_top) ZFSet.omega I
          (sideTriples M (St hG B.index_top) I d c (gs (G := G) B.index_top)) Z x a n i q) :
    ∃ A₁ ∈ St hG B.index_top, ∃ K ∈ St hG B.index_top, ∃ H ∈ St hG B.index_top,
      Refines (St hG B.index_top) ZFSet.omega (aleph1In (St hG B.index_top)) I
        (sideTriples M (St hG B.index_top) I d c (gs (G := G) B.index_top)) (stages hG) δ n i A Z
          f τ A₁ K H := by
  have hN := ground_subset hG B.index_top
  have h1 := aleph1_st hG B.index_top
  have hgs := gs_mem hG B.index_top
  have hO := aleph1In_mem (M := St hG B.index_top)
  have hIN := hN hM.num_mem
  have hdN := hN hM.blocks.mem
  have hcN := hN hM.code_mem
  have hAO := hF.stationary.1
  have hAN {x : ZFSet.{u}} (hx : x ∈ A) := trans hA hx
  have hord : (aleph1In (St hG B.index_top)).IsOrdinal := isOrdinal_aleph1In
  have hδt : δ.IsTransitive := hδ.elim (· ▸ hord.isTransitive) fun h ↦ (hord.mem h).isTransitive
  have ht := (isTests_iff h1 hK).mp hd
  obtain ⟨φ, hφ, hdom, hm⟩ := exists_family hA hZ hf hγ hδ hF
  have hbit {x s a q : ZFSet.{u}} (h : Member φ x s a) (hqx : q ∈ x) (hqδ : q ∈ δ) :
      q ∈ s ↔ ZFSet.pair x q ∈ Z := by
    obtain ⟨hx, ha, hp, he⟩ := (hm x s a).mp h
    exact ((rowCut_iff ha).mpr he).2 q (hF.above x hx a ha hp q hqx hqδ)
  have hsame {x s a v s' a' q : ZFSet.{u}} (h : Member φ x s a) (h' : Member φ v s' a')
      (hvx : v ∈ x) (hqv : q ∈ v) (hqt : q ∈ τ) :
      ((q ∈ s ↔ q ∈ s') ↔ SameAt Z Z x v q) ∧
        ((q ∈ s ↔ q ∉ s') ↔ ¬ SameAt Z Z x v q) ∧
        ((∀ z ∈ q, z ∈ s ↔ z ∈ s') ↔ ∀ z ∈ q, SameAt Z Z x v z) := by
    have hqx := mem_aleph1In_trans (hφ.member h).1 hqv hvx
    have hqδ := ht.subset hqt
    rw [hbit h hqx hqδ, hbit h' hqv hqδ, SameAt]
    refine ⟨Iff.rfl, by tauto, forall₂_congr fun z hz ↦ ?_⟩
    exact iff_congr (hbit h (mem_aleph1In_trans (hφ.member h).1 hz hqx) (hδt q hqδ hz))
      (hbit h' (mem_aleph1In_trans (hφ.member h').1 hz hqv) (hδt q hqδ hz))
  have hb : Bad I d c δ τ 𝒦 n i φ hG := by
    refine ⟨ht, hK, ?_, ?_, ?_⟩
    · rw [hdom]
      intro U hU hUA hs
      obtain ⟨T, hT, hTU, hTs, hp⟩ := hF.prefixes U hU hUA hs
      refine ⟨T, hT, hTU, hTs, fun x hx s a h q hqx hqt ↦ ?_⟩
      obtain ⟨v, hv, hqv, hvx, h₁, h₂⟩ := hp x hx q hqx hqt
      exact ⟨v, hv, hqv, hvx, fun _ _ h' ↦
        let hh := hsame h h' hvx hqv hqt
        ⟨hh.1.mpr h₁, hh.2.2.mpr h₂⟩⟩
    · rintro x s a v s' a' h h' hvx q ⟨hqv, hqt, h₁, h₂⟩
      obtain ⟨hx, ha, hp, rfl⟩ := (hm x s a).mp h
      have hv := ((hm _ _ _).mp h').1
      have hh := hsame h h' hvx hqv hqt
      have hqx := mem_aleph1In_trans (hAO hx) hqv hvx
      obtain ⟨z, hz, hbad⟩ := hbad x hx {q} (singleton_mem (trans (hAN hx) hqx))
        (.inl ⟨v, hv, hvx, q, hqv, hqt, hh.2.1.mp h₁, hh.2.2.mp h₂, rfl⟩) a ha hp
      obtain rfl := ZFSet.mem_singleton.mp hz
      exact (avoidsAt_iff hN h1 rfl hM.num hIN hgs hdN hcN hZ (hAN hx) ha
        (hF.above x hx a ha hp _ hqx (ht.subset hqt))).mp hbad
    · intro x s a h L hL hl
      obtain ⟨hx, ha, hp, rfl⟩ := (hm x s a).mp h
      obtain ⟨q, hq, hbad⟩ := hbad x hx L (trans hK hL) (.inr ⟨hL, hl⟩) a ha hp
      have hqδ : q ∈ δ := (ht.full hL).symm ▸ h1 ▸ mem_aleph1_trans (hl hq) (hAO hx)
      exact ⟨q, hq, (avoidsAt_iff hN h1 rfl hM.num hIN hgs hdN hcN hZ (hAN hx) ha
        (hF.above x hx a ha hp _ (hl hq) hqδ)).mp hbad⟩
  obtain ⟨A₁, K, H, hR⟩ := exists_isRefinement hG hM hφ (hdom.symm ▸ hF.stationary) hn hb
  have hsub : A₁ ⊆ A := hdom ▸ hR.subset
  have hmem {x a : ZFSet.{u}} (hx : x ∈ A₁) (ha : a ∈ aleph1In (St hG B.index_top))
      (h : ZFSet.pair x a ∈ f) : Member φ x (row (St hG B.index_top) Z x ∩ a) a :=
    (hm _ _ _).mpr ⟨hsub hx, ha, h, rfl⟩
  refine ⟨A₁, hR.index_mem, K, hR.tests_mem, H, hR.mem, hsub, hR.stationary,
    (isTests_iff h1 hR.tests_mem).mpr hR.tests, fun x _ L _ ↦ hR.below x L,
    fun x hx a ha h L _ hL ↦ ?_, fun x hx L _ ht ↦ ?_, fun x hx a ha h b hb hba hxb ↦ ?_⟩
  · obtain ⟨q, hq, havoid⟩ := hR.avoids x hx _ _ (hmem hx ha h) L hL
    obtain ⟨h₁, h₂⟩ := hR.below x L hL q hq
    exact ⟨q, hq, (avoidsAt_iff hN h1 rfl hM.num hIN hgs hdN hcN hZ (hAN (hsub hx)) ha
      (hF.above x (hsub hx) a ha h q h₁ h₂)).mpr havoid⟩
  · rcases ht with ⟨v, hv, hvx, q, hqv, hqt, h₁, h₂, rfl⟩ | ⟨hL, hl⟩
    · obtain ⟨a, ha, h, -⟩ := hF.lengths x (hAO (hsub hx))
      obtain ⟨a', ha', h', -⟩ := hF.lengths v (hAO (hsub hv))
      have hh := hsame (hmem hx ha h) (hmem hv ha' h') hvx hqv hqt
      exact hR.drops x hx v hv hvx _ _ _ _ (hmem hx ha h) (hmem hv ha' h') q
        ⟨hqv, hqt, hh.2.1.mpr h₁, hh.2.2.mpr h₂⟩
    · exact hR.places x hx L hL hl
  · have hab : row (St hG B.index_top) Z x ∩ a ∩ b = row (St hG B.index_top) Z x ∩ b :=
      inter_inter_of_subset (hba.elim (· ▸ fun _ h ↦ h) ((hord.mem ha).isTransitive b ·))
    have hnode {v a : ZFSet.{u}} (hv : v ∈ A) (ha : a ∈ aleph1In (St hG B.index_top)) :
        row (St hG B.index_top) Z v ∩ a ∈
          powersetIn (St hG B.index_top) (aleph1In (St hG B.index_top)) :=
      (mem_powersetIn hO).mpr ⟨inter_mem (row_mem hZ (hAN hv)) (trans hO ha), fun z hz ↦
        mem_aleph1_trans (zfInter_subset_right hz) ha⟩
    have hP {s : ZFSet.{u}} (hs : s ∈ powersetIn (St hG B.index_top)
        (aleph1In (St hG B.index_top))) : s ∈ St hG B.index_top := ((mem_powersetIn hO).mp hs).1
    refine (hR.good x hx _ _ (hmem hx ha h) b (ZFSet.mem_insert_iff.mpr hba) hxb).imp ?_ fun hs ↦ ?_
    · rintro ⟨v, hvx, s', a', hD', ρ, hρ, ρ', hρ', h₁, h₂, h₃⟩
      obtain ⟨hv, ha', h', rfl⟩ := (hm _ _ _).mp hD'
      rw [hab] at h₁
      have hA₂ := hN (aleph2In_mem (M := M.carrier))
      exact ⟨v, hvx, hv, a', ha', h', _, hP (hnode (hsub hx) hb), _, hP (hnode hv ha'),
        (rowCut_iff hb).mpr rfl, (rowCut_iff ha').mpr rfl, ρ, trans hA₂ hρ, ρ', trans hA₂ hρ',
          (mem_stages hG).mpr ⟨hnode (hsub hx) hb, hρ, h₁⟩,
            (mem_stages hG).mpr ⟨hnode hv ha', hρ', h₂⟩, h₃⟩
    · rw [hab] at hs
      exact splitsAt_of_splits hN h1 hM.num hIN hgs hdN hcN hZ hR.mem (hAN (hsub hx)) hb hs

/-- The first places at which the branches of `Y` leave a branch of `Z`. -/
theorem exists_places {N : Set ZFSet.{u}} [TransitiveModel N] {j : ZFSet.{u}} (hZ : Z ∈ N)
    (hY : Y ∈ N) (hj : j ∈ N) (h : ∀ n ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In N, ¬ SameAt Z Y j n ξ) :
    ∃ D ∈ N, ∀ n ∈ ZFSet.omega.{u}, ∃ d ∈ aleph1In N, ZFSet.pair n d ∈ D ∧
      (∀ d', ZFSet.pair n d' ∈ D → d' = d) ∧ ¬ SameAt Z Y j n d ∧ ∀ ξ ∈ d, SameAt Z Y j n ξ := by
  let R (n d : ZFSet.{u}) : Prop := ¬ SameAt Z Y j n d ∧ ∀ ξ ∈ d, SameAt Z Y j n ξ
  have hR : ZFSet.pairSep R ZFSet.omega (aleph1In N) ∈ N := by
    refine pairSep_mem (P := R) ?_ omega_mem aleph1In_mem
    unfold R SameAt
    tvdef
  refine ⟨_, hR, fun n hn ↦ ?_⟩
  obtain ⟨d, ⟨hd, hd'⟩, hmin⟩ := ZFSet.mem_wf.has_min {ξ | ξ ∈ aleph1In N ∧ ¬ SameAt Z Y j n ξ}
    (h n hn)
  have h₁ : ∀ ξ ∈ d, SameAt Z Y j n ξ := fun ξ hξ ↦ by
    by_contra h
    exact hmin ξ ⟨mem_aleph1_trans hξ hd, h⟩ hξ
  refine ⟨d, hd, pair_mem_pairSep.mpr ⟨hn, hd, hd', h₁⟩, fun d' h ↦ ?_, hd', h₁⟩
  obtain ⟨-, h₂, h₃, h₄⟩ := pair_mem_pairSep.mp h
  rcases lt_trichotomy_aleph1 h₂ hd with h | h | h
  exacts [(h₃ (h₁ _ h)).elim, h, (hd' (h₄ _ h)).elim]

/-- The stationary refinements and separation of sequences give a system of nodes. -/
theorem refinedSplittingIn_of_separates [Book.Ccc B] (hM : IsNodeModel hG I d c)
    (hsep : Separates d c hG I) : RefinedSplittingIn (M.extend _ hG).carrier := by
  rw [← st_top hG]
  have hN := ground_subset hG B.index_top
  have h1 := aleph1_st hG B.index_top
  have hgs := gs_mem hG B.index_top
  have hO := aleph1In_mem (M := St hG B.index_top)
  have hIN := hN hM.num_mem
  have hdN := hN hM.blocks.mem
  have hcN := hN hM.code_mem
  refine ⟨I, hIN, _, realTriples_mem hN hgs hdN hcN, _, sideTriples_mem hN h1 hIN hgs hdN hcN,
    stages hG, stages_mem hG, isSystem hN h1 hM.num hIN hgs hdN hcN,
      fun s _ ρ _ σ _ ↦ stages_unique hG, fun Z hZ Y hY j hj h ↦ ?_,
        fun δ _ hδ γ hγ n hn i _ A hA Z hZ f hf τ _ 𝒦 hK hF hd hbad ↦
          exists_refines hG hM hδ hγ hn hA hZ hf hK hF hd hbad⟩
  have hjN := trans hO hj
  obtain ⟨D, hD, hDm⟩ := exists_places hZ hY hjN h
  have hxN := row_mem hZ hjN
  have hxO : row (St hG B.index_top) Z j ⊆ aleph1In M.carrier := fun z hz ↦ h1 ▸ (mem_row.mp hz).1
  obtain ⟨C, hC, hCa⟩ := exists_along hN h1 hIN hgs hdN hcN hxN
  have hCN := ((mem_powersetIn (h1 ▸ prod_mem hO hO)).mp hC).1
  obtain ⟨b, hb, hinf⟩ := hsep _ hxN hxO C hCN hCa D hD fun n hn ↦
    let ⟨d, hd, h₁, h₂, _⟩ := hDm n hn
    ⟨d, h1 ▸ hd, h₁, h₂⟩
  have hb' : b ∈ aleph1In (St hG B.index_top) := h1.symm ▸ hb
  refine ⟨b, hb', fun m hm ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨n, ⟨hn, d, hnd, hs⟩, hnm⟩ := hinf.exists_notMem_finite
    ((Set.finite_Iic m).image zfNat.{u})
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hmn : m < n := not_le.mp fun h ↦ hnm ⟨n, h, rfl⟩
  refine ⟨_, hn, zfNat_mem_iff.mpr hmn, ?_⟩
  obtain ⟨d₀, hd, -, huniq, hd₁, hd₂⟩ := hDm _ hn
  obtain rfl := huniq d hnd
  rintro (⟨h₁, h₂⟩ | ⟨q, hqb, h₁, h₂, s, -, hs', h₃⟩)
  · rcases hs with rfl | ⟨hdb, -⟩
    exacts [hd₁ h₂, hd₁ (h₁ _ hdb)]
  · have hqd : q = d := by
      rcases lt_trichotomy_aleph1 (mem_aleph1_trans hqb hb') hd with h | h | h
      exacts [(h₂ (hd₂ _ h)).elim, h, (hd₁ (h₁ _ h)).elim]
    subst hqd
    obtain rfl := (rowCut_iff hb').mp hs'
    rw [tr_sideTriples hN h1 hM.num hIN hgs hdN hcN hb' hxN hqb hCa] at h₃
    rcases hs with rfl | ⟨-, hs⟩
    · exact ZFSet.mem_irrefl _ hqb
    · exact hs (h₃.trans (mem_row.trans (and_iff_right hb')).symm)

/-- **The last model of the iteration for the independent splitting principle has a system of nodes
with refinements.** -/
theorem _root_.TopologyByExample.IndependentSplitting.IsBook.refinedSplittingIn
    {B : Book M} {S : Setup M}
    (hB : IsBook S B) (hCH : CHIn M.carrier) (hdia : DiamondIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G) : RefinedSplittingIn (M.extend _ hG).carrier := by
  obtain ⟨I, hM, hIe⟩ := hB.exists_isNodeModel hCH hG
  have hc : Covers S hG := fun _ hs hsO ↦ hB.stationaryCoveringIn_dataSet hCH hdia hG hs hsO
    (empty_mem _) empty_subset_aleph1
  exact refinedSplittingIn_of_separates hG hM (hc.separates hG hIe)

end Last

end TopologyByExample.Forcing.EfimovSpace
