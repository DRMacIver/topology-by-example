/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Cohen
public import TopologyByExample.Forcing.IndependentSplitting.LimitStep

/-!
# The level of a node and its data

Fix a finite support iteration of length `ω₂` which uses the poset of finite partial functions from
`ω₁` to `2` at limit stages. The level of a pair of sets of countable ordinals is the least limit
stage to which both belong. The data of the pair at a countable ordinal `δ` are the values of the
generic function of this stage on the block `δ`. All this is expressed by bounded formulas whose
parameters are the generic filter and sets of the ground model.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book CccPrecaliber

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
  {α β a p q x y s r d c e h δ n : ZFSet.{u}}

/-! ### The formulas -/

/-- Ambient conditions for either width of iteration. -/
noncomputable def ambient (M : CTM.{u}) : ZFSet.{u} :=
  finPartialFunsIn M.carrier (aleph2In M.carrier) (aleph2In M.carrier)

theorem ambient_mem : ambient M ∈ M.carrier :=
  finPartialFunsIn_mem aleph2In_mem aleph2In_mem

theorem mem_ambient (hα : B.Index α) (hp : p ∈ U.frame.conds α) : p ∈ ambient M := by
  obtain ⟨hm, hs, hf, hd⟩ := (U.frame.mem_conds (B.index_mem hα)).mp hp
  refine (mem_finPartialFunsIn aleph2In_mem aleph2In_mem).mpr ⟨hm, fun z hz ↦ ?_, hf, hd⟩
  obtain ⟨a, ha, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  exact ZFSet.pair_mem_prod.mpr ⟨B.index_subset hα ha, U.upper hw⟩

/-- The sets of pairs of a condition and a countable ordinal in the ground model. -/
noncomputable def nameSets (M : CTM.{u}) : ZFSet.{u} :=
  powersetIn M.carrier (ZFSet.prod (ambient M) (aleph1In M.carrier))

theorem nameSets_mem : nameSets M ∈ M.carrier :=
  powersetIn_mem (prod_mem ambient_mem aleph1In_mem)

/-- The set `x` is given by a set of the ground model and the members of `g` whose domains are
contained in `a`. -/
def Lives (M : CTM.{u}) (g a x : ZFSet.{u}) : Prop :=
  ∃ τ ∈ nameSets M, ∀ η ∈ aleph1In M.carrier, η ∈ x ↔ ∃ p ∈ g,
    (∀ b ∈ aleph2In M.carrier, ∀ w ∈ aleph2In M.carrier, ZFSet.pair b w ∈ p → b ∈ a) ∧
      ZFSet.pair p η ∈ τ

/-- The limit `a` is the level of the pair `(x, y)`. -/
def IsLevel (M : CTM.{u}) (g a x y : ZFSet.{u}) : Prop :=
  IsLim a ∧ Lives M g a x ∧ Lives M g a y ∧ ∀ b ∈ a, IsLim b → ¬(Lives M g b x ∧ Lives M g b y)

/-- The generic function of stage `a` takes the value `1` at the place `(δ, n)`. -/
def BitAt (M : CTM.{u}) (d c g a δ n : ZFSet.{u}) : Prop :=
  ∃ p ∈ g, ∃ w ∈ aleph2In M.carrier, ∃ q ∈ cohen M.carrier, ZFSet.pair a w ∈ p ∧
    ZFSet.pair w q ∈ c ∧ ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair (ZFSet.pair δ n) ξ ∈ d ∧
      ZFSet.pair ξ {∅} ∈ q

/-- The data of the pair `(x, y)`. -/
def DataAt (M : CTM.{u}) (d c g x y δ n : ZFSet.{u}) : Prop :=
  ∃ a ∈ aleph2In M.carrier, IsLevel M g a x y ∧ BitAt M d c g a δ n

/-- The set `h` codes the data along the branch `(s, r)`. -/
def IsDataSet (M : CTM.{u}) (d c g s r h : ZFSet.{u}) : Prop :=
  ∀ δ ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair δ n ∈ h ↔
    ¬(DataAt M d c g (s ∩ δ) (r ∩ δ) δ n ↔ δ ∈ s)

section Definable

variable {N : Set ZFSet.{u}} [TransitiveModel N] {g : ZFSet.{u}}

theorem definable_isLim : Definable1 N IsLim := by
  have h0 := empty_mem N
  have h1 : Definable2 N (fun β γ : ZFSet.{u} ↦ β ∈ γ ∧ (∀ δ ∈ β, δ ∈ γ) ∧
      ∀ δ ∈ γ, δ = β ∨ δ ∈ β) := by
    tvdef
  have h2 : Definable1 N (fun α : ZFSet.{u} ↦ ∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ (∀ δ ∈ β, δ ∈ γ) ∧
      ∀ δ ∈ γ, δ = β ∨ δ ∈ β) := by
    tvdef [h1]
  refine h2.of_iff fun ρ _ ↦ forall₂_congr fun β _ ↦ ⟨fun ⟨γ, h1, h2, h3, h4⟩ ↦ ?_,
    fun h ↦ ⟨_, h, ZFSet.mem_insert _ _, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
      fun _ h ↦ ZFSet.mem_insert_iff.mp h⟩⟩
  suffices insert β β = γ from this ▸ h1
  ext δ
  exact ZFSet.mem_insert_iff.trans ⟨fun h ↦ h.elim (· ▸ h2) (h3 δ), h4 δ⟩

theorem definable_lives (hN : M.carrier ⊆ N) (hg : g ∈ N) : Definable2 N (Lives M g) := by
  have h1 := hN (nameSets_mem (M := M))
  have h2 := hN (aleph1In_mem (M := M.carrier))
  have h3 := hN (aleph2In_mem (M := M.carrier))
  unfold Lives
  generalize nameSets M = P, aleph1In M.carrier = O, aleph2In M.carrier = A at *
  tvdef

theorem definable_lives_inter (hN : M.carrier ⊆ N) (hg : g ∈ N) (hx : x ∈ N) :
    Definable2 N (fun a δ ↦ Lives M g a (x ∩ δ)) := by
  have h1 := hN (nameSets_mem (M := M))
  have h2 := hN (aleph1In_mem (M := M.carrier))
  have h3 := hN (aleph2In_mem (M := M.carrier))
  unfold Lives
  simp only [ZFSet.mem_inter]
  generalize nameSets M = P, aleph1In M.carrier = O, aleph2In M.carrier = A at *
  tvdef

end Definable

/-! ### Their meaning -/

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- A condition whose domain is contained in an earlier stage is a condition of this stage. -/
theorem mem_domain_of_dom (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α)
    (hp : p ∈ U.frame.conds α) (h : ∀ b w, ZFSet.pair b w ∈ p → b ∈ β) :
    p ∈ U.frame.conds β := by
  have he : restrict p β = p := by
    ext z
    refine ⟨fun h ↦ (mem_restrict.mp h).1, fun hz ↦ ?_⟩
    obtain ⟨b, -, w, -, rfl⟩ :=
      ZFSet.mem_prod.mp (((U.frame.mem_conds (B.index_mem hα)).mp hp).2.1 hz)
    exact mem_restrict.mpr ⟨hz, b, h b w hz, w, rfl⟩
  exact he ▸ restrict_mem_domain hα hβ hs hp

/-- The sets which are given by the members of the filter with domain contained in `a` are those
which belong to the stage `a`. -/
theorem lives_iff (hα : B.Index α) (ha : B.Index a) (hs : a ⊆ α) (hx : x ⊆ aleph1In M.carrier) :
    Lives M (gs (G := G) hα) a x ↔ x ∈ St hG ha := by
  have hO := aleph1In_mem (M := M.carrier)
  have hm {p : ZFSet.{u}} : (p ∈ gs (G := G) hα ∧ ∀ b ∈ aleph2In M.carrier,
      ∀ w ∈ aleph2In M.carrier, ZFSet.pair b w ∈ p → b ∈ a) ↔ p ∈ gs (G := G) ha := by
    rw [mem_gs hG hα, mem_gs hG ha]
    refine ⟨fun ⟨⟨h1, h2⟩, h3⟩ ↦ ⟨h1, mem_domain_of_dom hα ha hs h2 fun b w h ↦ ?_⟩, fun ⟨h1, h2⟩ ↦
      ⟨⟨h1, domain_mono_label hα ha hs h2⟩, fun b _ w _ h ↦ dom_subset ha h2 (mem_dom.mpr ⟨w, h⟩)⟩⟩
    obtain ⟨h4, h5⟩ := ZFSet.pair_mem_prod.mp (((U.frame.mem_conds (B.index_mem hα)).mp h2).2.1 h)
    exact h3 b (B.index_subset hα h4) w (U.upper h5) h
  constructor
  · rintro ⟨τ, hτ, h⟩
    have hN := ground_subset hG ha
    have h1 := hN (trans nameSets_mem hτ)
    have h2 := hN hO
    have h3 := gs_mem hG ha
    have he : x = ZFSet.sep (fun η ↦ ∃ p ∈ gs (G := G) ha, ZFSet.pair p η ∈ τ)
        (aleph1In M.carrier) := by
      ext η
      refine ⟨fun hη ↦ ?_, fun hη ↦ ?_⟩
      · obtain ⟨p, h4, h5, h6⟩ := (h η (hx hη)).mp hη
        exact ZFSet.mem_sep.mpr ⟨hx hη, p, hm.mp ⟨h4, h5⟩, h6⟩
      · obtain ⟨hη, p, h4, h5⟩ := ZFSet.mem_sep.mp hη
        obtain ⟨h4, h6⟩ := hm.mpr h4
        exact (h η hη).mpr ⟨p, h4, h6, h5⟩
    rw [he]
    exact sep_mem_of_definable (by tvdef) h2
  · intro hxa
    obtain ⟨E, hE, hT⟩ := exists_ground_table hG ha hxa
    have hD := prod_mem ambient_mem hO
    refine ⟨E ∩ ZFSet.prod (ambient M) (aleph1In M.carrier),
      (mem_powersetIn hD).mpr ⟨inter_mem hE hD, fun z hz ↦ (ZFSet.mem_inter.mp hz).2⟩,
        fun η hη ↦ ((hT ∅).mem_iff η hη).trans ⟨fun ⟨p, hp, h⟩ ↦ ?_, fun ⟨p, hp, h1, h2⟩ ↦ ?_⟩⟩
    · obtain ⟨h4, h6⟩ := hm.mpr ((mem_gs hG ha).mpr hp)
      exact ⟨p, h4, h6, ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr
        ⟨mem_ambient ha hp.2, hη⟩⟩⟩
    · exact ⟨p, (mem_gs hG ha).mp (hm.mp ⟨hp, h1⟩), (ZFSet.mem_inter.mp h2).1⟩

/-- The meaning of the level of a pair. -/
theorem isLevel_iff (hα : B.Index α) (ha : B.Index a) (hs : a ⊆ α) (hx : x ⊆ aleph1In M.carrier)
    (hy : y ⊆ aleph1In M.carrier) : IsLevel M (gs (G := G) hα) a x y ↔ IsLim a ∧ x ∈ St hG ha ∧
      y ∈ St hG ha ∧ ∀ (b : ZFSet.{u}) (hb : b ∈ a), IsLim b →
        ¬(x ∈ St hG (B.index_of_mem ha hb) ∧ y ∈ St hG (B.index_of_mem ha hb)) := by
  unfold IsLevel
  rw [lives_iff hG hα ha hs hx, lives_iff hG hα ha hs hy]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    forall₂_congr fun b hb ↦ ?_
  have h1 := B.index_of_mem ha hb
  have h2 : b ⊆ α := fun _ h ↦ hs (B.subset_of_mem ha hb h)
  rw [lives_iff hG hα h1 h2 hx, lives_iff hG hα h1 h2 hy]

/-- A pair has at most one level. -/
theorem IsLevel.unique {g b : ZFSet.{u}} (ha : B.Index a) (hb : B.Index b) (h1 : IsLevel M g a x y)
    (h2 : IsLevel M g b x y) : a = b := by
  rcases (B.index_ordinal ha).mem_trichotomous (B.index_ordinal hb) with h | h | h
  · exact (h2.2.2.2 a h h1.1 ⟨h1.2.1, h1.2.2.1⟩).elim
  · exact h
  · exact (h1.2.2.2 b h h2.1 ⟨h2.2.1, h2.2.2.1⟩).elim

include hG in
/-- The bits of a stage are determined by the next stage. -/
theorem bitAt_iff (hα : B.Index α) (ha : a ∈ α) :
    BitAt M d c (gs (G := G) hα) a δ n ↔ BitAt M d c (gs (G := G) B.index_top) a δ n := by
  have ht := B.index_top
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨h1, h2⟩ := (mem_gs hG hα).mp hp
    exact ⟨p, (mem_gs hG ht).mpr ⟨h1, domain_mono_label ht hα (B.index_subset hα) h2⟩, h⟩
  · rintro ⟨p, hp, w, hw, q, hq, h1, h⟩
    obtain ⟨h2, -⟩ := (mem_gs hG ht).mp hp
    exact ⟨restrict p α, (mem_gs hG hα).mpr (restrict_mem_res ht hα (B.index_subset hα) hG h2), w,
      hw, q, hq, mem_restrict.mpr ⟨h1, a, ha, w, rfl⟩, h⟩

include hG in
/-- The data of a pair whose level is known. -/
theorem dataAt_iff (hα : B.Index α) (ha : a ∈ α)
    (h : IsLevel M (gs (G := G) hα) a x y) :
    DataAt M d c (gs (G := G) hα) x y δ n ↔ BitAt M d c (gs (G := G) B.index_top) a δ n := by
  have ha' := B.index_of_mem hα ha
  refine Iff.trans ⟨fun ⟨b, hb, h1, h2⟩ ↦ ?_, fun h1 ↦ ⟨a, B.index_subset hα ha, h, h1⟩⟩
    (bitAt_iff hG hα ha)
  exact h.unique ha' (B.index_lt hb) h1 ▸ h2

include hG in
/-- The level of a pair does not depend on the stage in which it is computed. -/
theorem isLevel_congr (hα : B.Index α) (ha : B.Index a) (hs : a ⊆ α)
    (hx : x ⊆ aleph1In M.carrier) (hy : y ⊆ aleph1In M.carrier) :
    IsLevel M (gs (G := G) hα) a x y ↔ IsLevel M (gs (G := G) B.index_top) a x y := by
  rw [isLevel_iff hG hα ha hs hx hy, isLevel_iff hG B.index_top ha (B.index_subset ha) hx hy]

include hG in
/-- A pair which belongs to a limit stage has a level. -/
theorem exists_isLevel (ha : B.Index a) (hl : IsLim a) (hx : x ⊆ aleph1In M.carrier)
    (hy : y ⊆ aleph1In M.carrier) (h1 : x ∈ St hG ha) (h2 : y ∈ St hG ha) :
    ∃ b, B.Index b ∧ (b ∈ a ∨ b = a) ∧ IsLevel M (gs (G := G) B.index_top) b x y := by
  induction a using ZFSet.inductionOn with
  | _ a ih =>
  by_cases h : ∃ (b : ZFSet.{u}) (hb : b ∈ a), IsLim b ∧
    x ∈ St hG (B.index_of_mem ha hb) ∧ y ∈ St hG (B.index_of_mem ha hb)
  · obtain ⟨b, hb, hlb, h3, h4⟩ := h
    obtain ⟨b', h5, h6, h7⟩ := ih b hb (B.index_of_mem ha hb) hlb h3 h4
    exact ⟨b', h5, .inl (h6.elim (B.subset_of_mem ha hb ·) (· ▸ hb)), h7⟩
  · push Not at h
    exact ⟨a, ha, .inr rfl, (isLevel_iff hG B.index_top ha (B.index_subset ha) hx hy).mpr
      ⟨hl, h1, h2, fun b hb hlb h3 ↦ h b hb hlb h3.1 h3.2⟩⟩

end TopologyByExample.IndependentSplitting
