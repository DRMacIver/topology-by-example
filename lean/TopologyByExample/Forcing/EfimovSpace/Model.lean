/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Internal
public import TopologyByExample.Forcing.EfimovSpace.Separate
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# The last model has a system of nodes with refinements

The nodes of the last model of the iteration for the independent splitting principle, with the
numbering and the reals of the iteration and with the stages at which the nodes appear, satisfy the
internal form of the two facts about families and sequences:

* `IsBook.refinedSplittingIn`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs EfimovTree

variable {M : CTM.{u}}

/-! ### Rows and nodes -/

section Rows

variable {N : Set ZFSet.{u}} [TransitiveModel N]
  {Z Y A f φ H I C' d c g i j a a' b q v x δ γ n s s' D D' p : ZFSet.{u}}

/-- The branch with number `x` of `Z`. -/
private noncomputable def row (N : Set ZFSet.{u}) [TransitiveModel N] (Z x : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun ξ ↦ ZFSet.pair x ξ ∈ Z) (aleph1In N)

private theorem mem_row : a ∈ row N Z x ↔ a ∈ aleph1In N ∧ ZFSet.pair x a ∈ Z := ZFSet.mem_sep

private theorem row_mem (hZ : Z ∈ N) (hx : x ∈ N) : row N Z x ∈ N :=
  sep_mem_of_definable (by tvdef) aleph1In_mem

private theorem rowCut_iff (ha : a ∈ aleph1In N) : RowCut Z x a s ↔ s = row N Z x ∩ a := by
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

private theorem cut_subset : row N Z x ∩ a ⊆ a := fun _ h ↦ (ZFSet.mem_inter.mp h).2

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
  rw [inter_eq_self cut_subset] at h₁ h₂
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
    (hZ : Z ∈ N) (hx : x ∈ N) (hb : b ∈ aleph1In N)
    (h : Splits M I d c g (row N Z x ∩ b) b (ZFSet.pair x · ∈ H)) :
    SplitsAt N ZFSet.omega (aleph1In N) I (sideTriples M N I d c g) Z H x b := by
  intro s _ hs' hinf
  obtain rfl := (rowCut_iff hb).mp hs'
  have hs := inter_mem (row_mem hZ hx) (trans aleph1In_mem hb)
  obtain ⟨C, -, hC⟩ := exists_along hN h1 hIN hg hd hc hs
  have h₁ {q m : ZFSet.{u}} := isLevel_iff_levelAt hN h1 hI hIN hg hd hc hb hs hC (e := q) (n := m)
  have h₂ {q : ZFSet.{u}} (hq : q ∈ b) := tr_sideTriples hN h1 hI hIN hg hd hc hb hs hq hC
  rw [inter_eq_self cut_subset] at h₁
  simp only [inter_eq_self cut_subset] at h₂
  have hbo : b.IsOrdinal := isOrdinal_aleph1In.mem hb
  have hqb {q m : ZFSet.{u}} (hl : LevelAt I C (row N Z x ∩ b) b q m) : q ∈ b := by
    obtain ⟨c, hc, -, h, -⟩ := hl
    exact h.elim (· ▸ hc) fun h ↦ hbo.isTransitive _ hc h.1
  have key (P : Prop) := h C hC (fun k hk ↦
    let ⟨m, hm, hkm, q, _, hq, hl⟩ := hinf k hk
    ⟨m, hm, hkm, q, hq, h₁.mp hl⟩) P
  refine fun k hk ↦ ⟨?_, ?_⟩
  · obtain ⟨m, hm, hkm, q, hq, hl, hP⟩ := key True k hk
    exact ⟨m, hm, hkm, q, mem_aleph1_trans (hqb hl) hb, hq, h₁.mpr hl,
      (h₂ (hqb hl)).mpr (hP.mpr trivial)⟩
  · obtain ⟨m, hm, hkm, q, hq, hl, hP⟩ := key False k hk
    exact ⟨m, hm, hkm, q, mem_aleph1_trans (hqb hl) hb, hq, h₁.mpr hl,
      fun h ↦ hP.mp ((h₂ (hqb hl)).mp h)⟩

/-! ### The code of a family -/

/-- The members of a family which is given by its rows. -/
private def IsMember (N : Set ZFSet.{u}) [TransitiveModel N] (Z f g x p : ZFSet.{u}) : Prop :=
  ∃ s ∈ powersetIn N (aleph1In N), ∃ a ∈ aleph1In N, ∃ D ∈ aleph1In N,
    p = ZFSet.pair s (ZFSet.pair a D) ∧ RowCut Z x a s ∧ ZFSet.pair x a ∈ f ∧ ZFSet.pair x D ∈ g

private theorem exists_family (hA : A ∈ N) (hZ : Z ∈ N) (hf : f ∈ N) (hg : g ∈ N)
    (hγ : γ ∈ aleph1In N) (hδ : δ = aleph1In N ∨ δ ∈ aleph1In N)
    (hF : IsFam N (aleph1In N) δ γ A f g) :
    ∃ φ, IsFamily N δ γ φ ∧ dom φ = A ∧ ∀ x s a D, Member φ x s a D ↔ x ∈ A ∧ a ∈ aleph1In N ∧
      D ∈ aleph1In N ∧ ZFSet.pair x a ∈ f ∧ ZFSet.pair x D ∈ g ∧ s = row N Z x ∩ a := by
  have hO := aleph1In_mem (M := N)
  have hP := powersetIn_mem hO
  have hAO := hF.stationary.1
  let B := ZFSet.prod (powersetIn N (aleph1In N)) (ZFSet.prod (aleph1In N) (aleph1In N))
  have hφ : ZFSet.pairSep (IsMember N Z f g) A B ∈ N := by
    refine pairSep_mem (P := IsMember N Z f g) ?_ hA (prod_mem hP (prod_mem hO hO))
    unfold IsMember RowCut
    generalize powersetIn N (aleph1In N) = P, aleph1In N = O at *
    tvdef
  have hm (x s a D : ZFSet.{u}) : Member (ZFSet.pairSep (IsMember N Z f g) A B) x s a D ↔ x ∈ A ∧
      a ∈ aleph1In N ∧ D ∈ aleph1In N ∧ ZFSet.pair x a ∈ f ∧ ZFSet.pair x D ∈ g ∧
        s = row N Z x ∩ a := by
    refine Filling.pair_mem_pairSep.trans ⟨?_, ?_⟩
    · rintro ⟨hx, -, s', -, a', ha, D', hD, he, h₁, h₂, h₃⟩
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨hx, ha, hD, h₂, h₃, (rowCut_iff ha).mp h₁⟩
    · rintro ⟨hx, ha, hD, h₂, h₃, rfl⟩
      have hs : row N Z x ∩ a ∈ powersetIn N (aleph1In N) := (mem_powersetIn hO).mpr
        ⟨inter_mem (row_mem hZ (trans hA hx)) (trans hO ha), fun z hz ↦
          mem_aleph1_trans (cut_subset hz) ha⟩
      exact ⟨hx, ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.pair_mem_prod.mpr ⟨ha, hD⟩⟩, _, hs, a, ha, D,
        hD, rfl, (rowCut_iff ha).mpr rfl, h₂, h₃⟩
  have hform (x p : ZFSet.{u}) (h : ZFSet.pair x p ∈ ZFSet.pairSep (IsMember N Z f g) A B) :
      ∃ s a D, p = ZFSet.pair s (ZFSet.pair a D) ∧ x ∈ A ∧ a ∈ aleph1In N ∧ D ∈ aleph1In N ∧
        ZFSet.pair x a ∈ f ∧ ZFSet.pair x D ∈ g ∧ s = row N Z x ∩ a := by
    obtain ⟨-, -, s, -, a, -, D, -, rfl, -⟩ := Filling.pair_mem_pairSep.mp h
    exact ⟨s, a, D, rfl, (hm x s a D).mp h⟩
  refine ⟨_, ⟨hφ, fun x p q hp hq ↦ ?_, fun x p hp ↦ ?_, ZFSet.mem_insert_iff.mpr hδ, hγ⟩, ?_, hm⟩
  · obtain ⟨s, a, D, rfl, hx, ha, hD, h₁, h₂, rfl⟩ := hform x p hp
    obtain ⟨s', a', D', rfl, -, ha', hD', h₁', h₂', rfl⟩ := hform x q hq
    obtain ⟨a₀, -, -, h₃⟩ := hF.lengths x (hAO hx)
    obtain ⟨D₀, -, -, h₄⟩ := hF.places x (hAO hx)
    rw [h₃ a ha h₁, h₃ a' ha' h₁', h₄ D hD h₂, h₄ D' hD' h₂']
  · obtain ⟨s, a, D, rfl, hx, ha, hD, h₁, h₂, rfl⟩ := hform x p hp
    refine ⟨hAO hx, _, inter_mem (row_mem hZ (trans hA hx)) (trans hO ha), a, ha, D, hD, rfl,
      cut_subset, hF.above x hx a ha h₁, hF.bounded.imp_right fun h z hz ↦ h x hx a ha h₁ z hz⟩
  · ext x
    refine mem_dom.trans ⟨fun ⟨p, hp⟩ ↦ ?_, fun hx ↦ ?_⟩
    · obtain ⟨s, a, D, -, hx, -⟩ := hform x p hp
      exact hx
    · obtain ⟨a, ha, h₁, -⟩ := hF.lengths x (hAO hx)
      obtain ⟨D, hD, h₂, -⟩ := hF.places x (hAO hx)
      exact ⟨_, (hm x _ a D).mpr ⟨hx, ha, hD, h₁, h₂, rfl⟩⟩

/-- The drops of the family agree with the places which are given by the rows. -/
private theorem drops_iff (hδ : δ.IsTransitive) (hx : x.IsTransitive) (hxO : x ∈ aleph1In N)
    (hvx : v ∈ x) (ha : ∀ e ∈ x, e ∈ δ → e ∈ a) (ha' : ∀ e ∈ v, e ∈ δ → e ∈ a')
    (hD : ZFSet.pair v D ∈ g) (hDu : ∀ q ∈ aleph1In N, ZFSet.pair v q ∈ g → q = D) :
    Drops δ v (row N Z v ∩ a') D x (row N Z x ∩ a) q ↔ DropAt δ Z g x v q := by
  have hs {z : ZFSet.{u}} (hz : z ∈ x) (hzδ : z ∈ δ) :
      z ∈ row N Z x ∩ a ↔ ZFSet.pair x z ∈ Z := by
    rw [ZFSet.mem_inter, mem_row, and_iff_left (ha z hz hzδ),
      and_iff_right (mem_aleph1_trans hz hxO)]
  have hs' {z : ZFSet.{u}} (hz : z ∈ v) (hzδ : z ∈ δ) :
      z ∈ row N Z v ∩ a' ↔ ZFSet.pair v z ∈ Z := by
    rw [ZFSet.mem_inter, mem_row, and_iff_left (ha' z hz hzδ),
      and_iff_right (mem_aleph1_trans hz (mem_aleph1_trans hvx hxO))]
  refine and_congr_right fun hqx ↦ and_congr_right fun hqδ ↦ or_congr ?_ ?_
  · refine and_congr_right fun hqv ↦ and_congr ?_ (forall₂_congr fun z hz ↦ ?_)
    · rw [hs hqx hqδ, hs' hqv hqδ, SameAt]
      tauto
    · have hv : v.IsTransitive := (isOrdinal_aleph1In.mem (mem_aleph1_trans hvx hxO)).isTransitive
      rw [hs (hx q hqx hz) (hδ q hqδ hz), hs' (hv q hqv hz) (hδ q hqδ hz), SameAt]
  · have hq : ZFSet.pair v q ∈ g ↔ q = D :=
      ⟨hDu q (mem_aleph1_trans hqx hxO), fun h ↦ h ▸ hD⟩
    rw [← hq]
    refine and_congr_right fun hvq ↦ ?_
    obtain rfl := hq.mp hvq
    refine and_congr_right fun h ↦ forall₂_congr fun z hz ↦ ?_
    have hzδ := hδ _ hqδ (h z hz)
    rw [hs (hx _ hvx hz) hzδ, hs' hz hzδ, SameAt]

end Rows

/-! ### The last model -/

section Last

variable {B : Book M} {G : Set ZFSet.{u}} {I d c L Z Y A f g δ γ n i : ZFSet.{u}}

/-- The stages of the nodes. -/
private noncomputable def stages (hG : IsGeneric (B.poset B.index_top) G) : ZFSet.{u} :=
  ZFSet.pairSep (fun s ρ ↦ HasLevel hG ρ s)
    (powersetIn (St hG B.index_top) (aleph1In (St hG B.index_top))) (aleph2In M.carrier)

variable (hG : IsGeneric (B.poset B.index_top) G)

private theorem stages_mem : stages hG ∈ St hG B.index_top :=
  pairSep_mem (P := fun s ρ ↦ HasLevel hG ρ s) (by
      have h := definable_hasLevel hG
      tvdef [h])
    (powersetIn_mem aleph1In_mem) (ground_subset hG B.index_top aleph2In_mem)

private theorem mem_stages {s ρ : ZFSet.{u}} : ZFSet.pair s ρ ∈ stages hG ↔
    s ∈ powersetIn (St hG B.index_top) (aleph1In (St hG B.index_top)) ∧
      ρ ∈ aleph2In M.carrier ∧ HasLevel hG ρ s :=
  Filling.pair_mem_pairSep

private theorem stages_unique {s ρ σ : ZFSet.{u}} (h : ZFSet.pair s ρ ∈ stages hG)
    (h' : ZFSet.pair s σ ∈ stages hG) : ρ = σ :=
  let ⟨_, h₁, h₂⟩ := (mem_stages hG).mp h
  let ⟨_, h₃, h₄⟩ := (mem_stages hG).mp h'
  h₂.unique hG (B.index_lt h₁) (B.index_lt h₃) h₄

private theorem exists_refines (hM : IsNodeModel hG I d c) (hδ : δ = aleph1In (St hG B.index_top) ∨
      δ ∈ aleph1In (St hG B.index_top))
    (hγ : γ ∈ aleph1In (St hG B.index_top)) (hn : n ∈ ZFSet.omega.{u})
    (hA : A ∈ St hG B.index_top) (hZ : Z ∈ St hG B.index_top) (hf : f ∈ St hG B.index_top)
    (hg : g ∈ St hG B.index_top)
    (hF : IsFam (St hG B.index_top) (aleph1In (St hG B.index_top)) δ γ A f g)
    (hbad : ∀ u ∈ A, ∀ v ∈ A, v ∈ u → ∀ q ∈ aleph1In (St hG B.index_top), DropAt δ Z g u v q →
      ∀ a ∈ aleph1In (St hG B.index_top), ZFSet.pair u a ∈ f →
        AvoidsAt (St hG B.index_top) ZFSet.omega I
          (sideTriples M (St hG B.index_top) I d c (gs (G := G) B.index_top)) Z u a n i q) :
    ∃ A₁ ∈ St hG B.index_top, ∃ H ∈ St hG B.index_top, Refines (St hG B.index_top) ZFSet.omega
      (aleph1In (St hG B.index_top)) I
        (sideTriples M (St hG B.index_top) I d c (gs (G := G) B.index_top)) (stages hG) δ n i A Z
          f g A₁ H := by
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
  obtain ⟨φ, hφ, hdom, hm⟩ := exists_family hA hZ hf hg hγ hδ hF
  have hdrop {x s a D v s' a' D' q : ZFSet.{u}} (h : Member φ x s a D) (h' : Member φ v s' a' D')
      (hvx : v ∈ x) : Drops δ v s' D' x s q ↔ DropAt δ Z g x v q := by
    obtain ⟨hx, ha, hD, h₁, h₂, rfl⟩ := (hm _ _ _ _).mp h
    obtain ⟨hv, ha', hD', h₁', h₂', rfl⟩ := (hm _ _ _ _).mp h'
    obtain ⟨D₀, -, -, h₀⟩ := hF.places v (hAO hv)
    exact drops_iff hδt (hord.mem (hAO hx)).isTransitive (hAO hx) hvx (hF.above x hx a ha h₁)
      (hF.above v hv a' ha' h₁') h₂' fun q hq h ↦ (h₀ q hq h).trans (h₀ D' hD' h₂').symm
  obtain ⟨A₁, H, hR⟩ := exists_isRefinement (i := i) (n := n) hG hM hφ
    (hdom.symm ▸ hF.stationary) hn fun x s a D v s' a' D' h h' hvx q hq ↦ by
      have hq' := (hdrop h h' hvx).mp hq
      obtain ⟨hx, ha, hD, h₁, h₂, rfl⟩ := (hm _ _ _ _).mp h
      obtain ⟨hv, -⟩ := (hm _ _ _ _).mp h'
      exact (avoidsAt_iff hN h1 rfl hM.num hIN hgs hdN hcN hZ (hAN hx) ha
        (hF.above x hx a ha h₁ q hq.1 hq.2.1)).mp
          (hbad x hx v hv hvx q (mem_aleph1_trans hq.1 (hAO hx)) hq' a ha h₁)
  have hsub : A₁ ⊆ A := hdom ▸ hR.subset
  have hmem {x a : ZFSet.{u}} (hx : x ∈ A) (ha : a ∈ aleph1In (St hG B.index_top))
      (h : ZFSet.pair x a ∈ f) : ∃ D, Member φ x (row (St hG B.index_top) Z x ∩ a) a D := by
    obtain ⟨D, hD, h₂, -⟩ := hF.places x (hAO hx)
    exact ⟨D, (hm _ _ _ _).mpr ⟨hx, ha, hD, h, h₂, rfl⟩⟩
  refine ⟨A₁, hR.index_mem, H, hR.mem, hsub, hR.stationary, fun x hx q _ h ↦ hR.below x q h,
    fun x hx a ha h q _ hq ↦ ?_, fun x hx v hv hvx q _ hq ↦ ?_, fun x hx a ha h b hb hba hxb ↦ ?_⟩
  · obtain ⟨D, hD⟩ := hmem (hsub hx) ha h
    obtain ⟨h₁, h₂⟩ := hR.below x q hq
    exact (avoidsAt_iff hN h1 rfl hM.num hIN hgs hdN hcN hZ (hAN (hsub hx)) ha
      (hF.above x (hsub hx) a ha h q h₁ h₂)).mpr (hR.avoids x hx _ _ _ hD q hq)
  · obtain ⟨a, ha, h, -⟩ := hF.lengths x (hAO (hsub hx))
    obtain ⟨a', ha', h', -⟩ := hF.lengths v (hAO (hsub hv))
    obtain ⟨D, hD⟩ := hmem (hsub hx) ha h
    obtain ⟨D', hD'⟩ := hmem (hsub hv) ha' h'
    exact hR.drops x hx v hv hvx _ _ _ _ _ _ hD hD' q ((hdrop hD hD' hvx).mpr hq)
  · obtain ⟨D, hD⟩ := hmem (hsub hx) ha h
    have hab : row (St hG B.index_top) Z x ∩ a ∩ b = row (St hG B.index_top) Z x ∩ b :=
      inter_inter_of_subset (hba.elim (· ▸ fun _ h ↦ h) ((hord.mem ha).isTransitive b ·))
    have hnode {v a : ZFSet.{u}} (hv : v ∈ A) (ha : a ∈ aleph1In (St hG B.index_top)) :
        row (St hG B.index_top) Z v ∩ a ∈
          powersetIn (St hG B.index_top) (aleph1In (St hG B.index_top)) :=
      (mem_powersetIn hO).mpr ⟨inter_mem (row_mem hZ (hAN hv)) (trans hO ha), fun z hz ↦
        mem_aleph1_trans (cut_subset hz) ha⟩
    have hP {s : ZFSet.{u}} (hs : s ∈ powersetIn (St hG B.index_top)
        (aleph1In (St hG B.index_top))) : s ∈ St hG B.index_top := ((mem_powersetIn hO).mp hs).1
    refine (hR.good x hx _ _ _ hD b (ZFSet.mem_insert_iff.mpr hba) hxb).imp ?_ fun hs ↦ ?_
    · rintro ⟨v, hvx, s', a', D', hD', ρ, hρ, ρ', hρ', h₁, h₂, h₃⟩
      obtain ⟨hv, ha', -, h', -, rfl⟩ := (hm _ _ _ _).mp hD'
      rw [hab] at h₁
      have hA₂ := hN (aleph2In_mem (M := M.carrier))
      exact ⟨v, hvx, hv, a', ha', h', _, hP (hnode (hsub hx) hb), _, hP (hnode hv ha'),
        (rowCut_iff hb).mpr rfl, (rowCut_iff ha').mpr rfl, ρ, trans hA₂ hρ, ρ', trans hA₂ hρ',
          (mem_stages hG).mpr ⟨hnode (hsub hx) hb, hρ, h₁⟩,
            (mem_stages hG).mpr ⟨hnode hv ha', hρ', h₂⟩, h₃⟩
    · rw [hab] at hs
      exact splitsAt_of_splits hN h1 hM.num hIN hgs hdN hcN hZ (hAN (hsub hx)) hb hs

/-- The first places at which the branches of `Y` leave a branch of `Z`. -/
private theorem exists_places {N : Set ZFSet.{u}} [TransitiveModel N] {j : ZFSet.{u}} (hZ : Z ∈ N)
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
  refine ⟨d, hd, Filling.pair_mem_pairSep.mpr ⟨hn, hd, hd', h₁⟩, fun d' h ↦ ?_, hd', h₁⟩
  obtain ⟨-, h₂, h₃, h₄⟩ := Filling.pair_mem_pairSep.mp h
  rcases lt_trichotomy_aleph1 h₂ hd with h | h | h
  exacts [(h₃ (h₁ _ h)).elim, h, (hd' (h₄ _ h)).elim]

/-- **The last model of the iteration for the independent splitting principle has a system of nodes
with refinements.** -/
theorem _root_.TopologyByExample.IndependentSplitting.IsBook.refinedSplittingIn {S : Setup M}
    (hB : IsBook S B) (hCH : CHIn M.carrier) (hdia : DiamondIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G) : RefinedSplittingIn (M.extend _ hG).carrier := by
  rw [← st_top hG]
  obtain ⟨I, hM, hIe⟩ := hB.exists_isNodeModel hCH hG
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
        fun δ _ hδ γ hγ n hn i _ A hA Z hZ f hf g hg hF hbad ↦
          exists_refines hG hM hδ hγ hn hA hZ hf hg hF hbad⟩
  have hjN := trans hO hj
  obtain ⟨D, hD, hDm⟩ := exists_places hZ hY hjN h
  have hxN := row_mem hZ hjN
  have hxO : row (St hG B.index_top) Z j ⊆ aleph1In M.carrier := fun z hz ↦ h1 ▸ (mem_row.mp hz).1
  obtain ⟨C, hC, hCa⟩ := exists_along hN h1 hIN hgs hdN hcN hxN
  have hCN := ((mem_powersetIn (h1 ▸ prod_mem hO hO)).mp hC).1
  obtain ⟨b, hb, hinf⟩ := hB.exists_often_sep hCH hdia hG hxN hxO hIe hCN hCa hD fun n hn ↦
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

end Last

end TopologyByExample.Forcing.EfimovSpace
