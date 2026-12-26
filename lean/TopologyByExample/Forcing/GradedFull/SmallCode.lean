/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.SmallPoset
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# Codes for small sets

A set which is hereditarily of size at most `ℵ₁` is coded by a subset of `(ω₁ × ω₁) ∪ ω₁`. We
replace the small conditions for destroying Souslin trees by their codes. Hence all conditions are
subsets of a fixed set of the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.SmallTrees

open TransitiveModel PPointLimit TreePoset

/-- The pair of `t` and `e` shows that `E` codes `x`: the set `t` is transitive with `x ⊆ t`, and
`e` maps `t` injectively into `w`. The empty set codes the pair of empty sets. -/
def Body (w E x t e : ZFSet.{u}) : Prop :=
  (E = ∅ ∧ ∃ a b, x = ZFSet.pair a b ∧ a = ∅ ∧ b = ∅) ∨
    ((∃ z ∈ E, z = z) ∧ x ⊆ t ∧ (∀ y ∈ t, ∀ z ∈ y, z ∈ t) ∧ IsInjection t w e ∧
      (∀ ξ ∈ w, ∀ η ∈ w, ZFSet.pair ξ η ∈ E ↔
        ∃ y ∈ t, ∃ z ∈ y, ZFSet.pair z ξ ∈ e ∧ ZFSet.pair y η ∈ e) ∧
      ∀ ξ ∈ w, ξ ∈ E ↔ ∃ y ∈ x, ZFSet.pair y ξ ∈ e)

/-- The defining property of codes is bounded. -/
theorem pureDelta0_body (w E x t e : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Body (ρ w) (ρ E) (ρ x) (ρ t) (ρ e)) := by
  refine (((PureDelta0.isEmpty E).and (.bex_pair x ((PureDelta0.isEmpty 1).and
    (PureDelta0.isEmpty 0)))).or ((PureDelta0.bex E (PureDelta0.eq 0 0)).and
      ((PureDelta0.subset x t).and ((PureDelta0.ball t (.ball 0 (PureDelta0.mem 0 (t + 2)))).and
        ((PureDelta0.isInjection t w e).and ((PureDelta0.ball w (.ball (w + 1)
          ((PureDelta0.pair_mem 1 0 (E + 2)).iff (.bex (t + 2) (.bex 0
            ((PureDelta0.pair_mem 0 3 (e + 4)).and (PureDelta0.pair_mem 1 2 (e + 4)))))))).and
              (.ball w ((PureDelta0.mem 0 (E + 1)).iff (.bex (x + 1)
                (PureDelta0.pair_mem 0 1 (e + 2))))))))))).of_iff fun _ ↦ Iff.rfl

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {w x x' y E E' D t e s a b p q : ZFSet.{u}}

private theorem body_subset {t' e' : ZFSet.{u}} (h : Body w E x t e) (h' : Body w E x' t' e') :
    x ⊆ x' := by
  rcases h with ⟨rfl, a, b, rfl, rfl, rfl⟩ | ⟨⟨z, hz, -⟩, hxt, htt, he, hr, hm⟩
  · rcases h' with ⟨-, a, b, rfl, rfl, rfl⟩ | ⟨⟨z, hz, -⟩, -⟩
    exacts [fun _ h ↦ h, (ZFSet.notMem_empty _ hz).elim]
  rcases h' with ⟨rfl, -⟩ | ⟨-, hxt', htt', he', hr', hm'⟩
  · exact (ZFSet.notMem_empty _ hz).elim
  have hp {t e y ξ : ZFSet.{u}} (h : IsInjection t w e) (hy : ZFSet.pair y ξ ∈ e) :
      y ∈ t ∧ ξ ∈ w := ZFSet.pair_mem_prod.mp (h.1.1 hy)
  have key : ∀ y y' ξ, ZFSet.pair y ξ ∈ e → ZFSet.pair y' ξ ∈ e' → y = y' := by
    intro y
    induction y using ZFSet.inductionOn with
    | h y ih =>
      intro y' ξ hy hy'
      obtain ⟨hyt, hξ⟩ := hp he hy
      obtain ⟨hyt', -⟩ := hp he' hy'
      ext z
      constructor
      · intro hz
        obtain ⟨ζ, hζ, -⟩ := he.1.2 z (htt _ hyt z hz)
        have hζ1 := (hp he hζ).2
        obtain ⟨v, hv, z', hz', hze, hve⟩ := (hr' ζ hζ1 ξ hξ).mp
          ((hr ζ hζ1 ξ hξ).mpr ⟨y, hyt, z, hz, hζ, hy⟩)
        obtain rfl := he'.2 _ hv _ hyt' _ hξ hve hy'
        exact ih z hz z' ζ hζ hze ▸ hz'
      · intro hz
        obtain ⟨ζ, hζ, -⟩ := he'.1.2 z (htt' _ hyt' z hz)
        have hζ1 := (hp he' hζ).2
        obtain ⟨v, hv, z', hz', hze, hve⟩ := (hr ζ hζ1 ξ hξ).mp
          ((hr' ζ hζ1 ξ hξ).mpr ⟨y', hyt', z, hz, hζ, hy'⟩)
        obtain rfl := he.2 _ hv _ hyt _ hξ hve hy
        exact ih z' hz' z ζ hze hζ ▸ hz'
  intro y hy
  obtain ⟨ξ, hξ, -⟩ := he.1.2 y (hxt hy)
  have hξ1 := (hp he hξ).2
  obtain ⟨y', hy', h⟩ := (hm' ξ hξ1).mp ((hm ξ hξ1).mpr ⟨y, hy, hξ⟩)
  exact key y y' ξ hξ h ▸ hy'

variable (V) in
/-- The set `E` codes the set `x` in the model. -/
def Codes (E x : ZFSet.{u}) : Prop := ∃ t ∈ V, ∃ e ∈ V, Body (aleph1In V) E x t e

/-- A code determines the set. -/
theorem Codes.unique (h : Codes V E x) (h' : Codes V E x') : x = x' := by
  obtain ⟨t, -, e, -, h⟩ := h
  obtain ⟨t', -, e', -, h'⟩ := h'
  exact ZFSet.ext fun _ ↦ ⟨fun hy ↦ body_subset h h' hy, fun hy ↦ body_subset h' h hy⟩

variable (V) in
/-- All codes are subsets of this set. -/
def base : ZFSet.{u} := ZFSet.prod (aleph1In V) (aleph1In V) ∪ aleph1In V

/-- The set containing all codes belongs to the model. -/
theorem base_mem : base V ∈ V := union_mem (prod_mem aleph1In_mem aleph1In_mem) aleph1In_mem

/-- The empty set codes the largest condition. -/
theorem codes_empty : Codes V ∅ (ZFSet.pair ∅ ∅) :=
  ⟨∅, empty_mem V, ∅, empty_mem V, .inl ⟨rfl, ∅, ∅, rfl, rfl, rfl⟩⟩

/-- Coding is a definable relation. -/
theorem definable_codes : Definable2 V (Codes V) := by
  have h1 := aleph1In_mem (M := V)
  have h := (pureDelta0_body.{u} 0 3 4 2 1).toDefinablePred (M := V)
  refine (DefinablePred.ex (DefinablePred.ex (h.spec h1))).of_iff fun _ _ ↦ Iff.rfl

/-- An ordered pair is not an ordinal. -/
private theorem pair_ne_ordinal (ha : a.IsOrdinal) : ZFSet.pair x y ≠ a := by
  rintro rfl
  have h1 : ({x} : ZFSet.{u}) ∈ ZFSet.pair x y := by
    rw [ZFSet.pair]; exact ZFSet.mem_pair.mpr (.inl rfl)
  rcases ZFSet.isOrdinal_empty.mem_trichotomous ha with h | h | h
  · rw [ZFSet.pair] at h
    rcases ZFSet.mem_pair.mp h with h | h
    · exact ZFSet.notMem_empty x (h ▸ ZFSet.mem_singleton.mpr rfl)
    · exact ZFSet.notMem_empty x (h ▸ ZFSet.mem_pair.mpr (.inl rfl))
  · exact ZFSet.notMem_empty _ (h ▸ h1)
  · exact ZFSet.notMem_empty _ h

/-- Every nonempty small set has a code. -/
theorem exists_code (hx : x ∈ Small V) (hne : ∃ y, y ∈ x) :
    ∃ E ∈ V, E ⊆ base V ∧ Codes V E x := by
  obtain ⟨e, he, hei⟩ := small_size hx
  have hxV := trans small_mem hx
  have htx := tc_mem hxV
  have h1 := aleph1In_mem (M := V)
  let E₁ := ZFSet.pairSep (fun ξ η ↦ ∃ y ∈ tc x, ∃ z ∈ y, ZFSet.pair z ξ ∈ e ∧
    ZFSet.pair y η ∈ e) (aleph1In V) (aleph1In V)
  let E₂ := ZFSet.sep (fun ξ ↦ ∃ y ∈ x, ZFSet.pair y ξ ∈ e) (aleph1In V)
  have hE₁ : E₁ ∈ V := pairSep_mem (by zfdef) h1 h1
  have hE₂ : E₂ ∈ V := sep_mem_of_definable (by zfdef) h1
  have ho := isOrdinal_aleph1In (M := V)
  have hm₂ {ξ} (hξ : ξ ∈ aleph1In V) : ξ ∈ E₁ ∪ E₂ ↔ ∃ y ∈ x, ZFSet.pair y ξ ∈ e := by
    rw [ZFSet.mem_union]
    constructor
    · rintro (h | h)
      · obtain ⟨_, -, _, -, rfl, -⟩ := ZFSet.mem_pairSep.mp h
        exact (pair_ne_ordinal (ho.mem hξ) rfl).elim
      · exact (ZFSet.mem_sep.mp h).2
    · exact fun h ↦ .inr (ZFSet.mem_sep.mpr ⟨hξ, h⟩)
  refine ⟨E₁ ∪ E₂, union_mem hE₁ hE₂, fun z hz ↦ ?_, tc x, htx, e, he, .inr ⟨?_, subset_tc x,
    fun y hy z hz ↦ isTransitive_tc x _ hy hz, hei, fun ξ hξ η hη ↦ ?_, fun ξ hξ ↦ hm₂ hξ⟩⟩
  · rcases ZFSet.mem_union.mp hz with h | h
    · obtain ⟨ξ, hξ, η, hη, rfl, -⟩ := ZFSet.mem_pairSep.mp h
      exact ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩))
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.sep_subset h))
  · obtain ⟨y, hy⟩ := hne
    obtain ⟨ξ, hξ, -⟩ := hei.1.2 y (subset_tc x hy)
    exact ⟨ξ, (hm₂ (ZFSet.pair_mem_prod.mp (hei.1.1 hξ)).2).mpr ⟨y, hy, hξ⟩, rfl⟩
  · rw [ZFSet.mem_union]
    constructor
    · rintro (h | h)
      · exact (pair_mem_sep.mp h).2.2
      · exact (pair_ne_ordinal (ho.mem (ZFSet.sep_subset h)) rfl).elim
    · exact fun h ↦ .inl (pair_mem_sep.mpr ⟨hξ, hη, h⟩)

/-- Every small condition has a code. -/
theorem exists_code_cond (hx : x ∈ conds' V) : ∃ E ∈ V, E ⊆ base V ∧ Codes V E x := by
  obtain ⟨hc, hs⟩ := ZFSet.mem_inter.mp hx
  obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hc
  exact exists_code hs ⟨{a}, by rw [ZFSet.pair]; exact ZFSet.mem_pair.mpr (.inl rfl)⟩

/-! ### The poset of codes -/

variable (V) in
/-- The order between codes of small conditions. -/
def CodeLe (E E' : ZFSet.{u}) : Prop :=
  ∃ x ∈ conds' V, ∃ y ∈ conds' V, Codes V E x ∧ Codes V E' y ∧ CondLe x y

/-- The order between codes is definable. -/
theorem definable_codeLe : Definable2 V (CodeLe V) := by
  have h := definable_codes (V := V)
  have hc := conds'_mem (V := V)
  have h' : Definable2 V CondLe :=
    (pureDelta0_condLe 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl
  unfold CodeLe
  zfdef [h, h']

variable (V) in
/-- The codes of the small conditions. -/
def codeConds : ZFSet.{u} := ZFSet.sep (fun E ↦ CodeLe V E E) (powersetIn V (base V))

/-- The set of codes belongs to the model. -/
theorem codeConds_mem : codeConds V ∈ V :=
  sep_mem_of_definable ((definable_codeLe.reindex fun _ ↦ 0).of_iff fun _ _ ↦ Iff.rfl)
    (powersetIn_mem base_mem)

/-- The defining property of the conditions. -/
theorem mem_codeConds : E ∈ codeConds V ↔ E ∈ V ∧ E ⊆ base V ∧ ∃ x ∈ conds' V, Codes V E x := by
  rw [codeConds, ZFSet.mem_sep, mem_powersetIn base_mem, and_assoc]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨fun ⟨x, hx, _, _, h, _⟩ ↦ ⟨x, hx, h⟩,
    fun ⟨x, hx, h⟩ ↦ ⟨x, hx, x, hx, h, h, ?_⟩⟩
  exact (small_le_iff.mp ((smallPoset V).le_refl _ hx)).2.2

variable (V) in
/-- **The poset of codes of small conditions.** -/
def codedPoset : ForcingPoset V where
  P := codeConds V
  le := ZFSet.pairSep (CodeLe V) (codeConds V) (codeConds V)
  one := ∅
  P_mem := codeConds_mem
  le_mem := pairSep_mem definable_codeLe codeConds_mem codeConds_mem
  one_mem := empty_mem V
  one_mem_P := mem_codeConds.mpr ⟨empty_mem V, ZFSet.empty_subset _, _,
    (smallPoset V).one_mem_P, codes_empty⟩
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun _ hp ↦ pair_mem_sep.mpr ⟨hp, hp, (ZFSet.mem_sep.mp hp).2⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, -, x, hx, y, hy, h₁, h₂, h₃⟩ := pair_mem_sep.mp h
    obtain ⟨-, hr, y', hy', z, hz, h₄, h₅, h₆⟩ := pair_mem_sep.mp h'
    obtain rfl := h₂.unique h₄
    exact pair_mem_sep.mpr ⟨hp, hr, x, hx, z, hz, h₁, h₅, h₃.trans h₆⟩
  le_one := fun p hp ↦ by
    obtain ⟨-, -, x, hx, h⟩ := mem_codeConds.mp hp
    have h1 := (smallPoset V).le_one x hx
    exact pair_mem_sep.mpr ⟨hp, mem_codeConds.mpr ⟨empty_mem V, ZFSet.empty_subset _, _,
      (smallPoset V).one_mem_P, codes_empty⟩, x, hx, _, (smallPoset V).one_mem_P, h, codes_empty,
      (small_le_iff.mp h1).2.2⟩

/-- The order between codes is the order of the coded conditions. -/
theorem coded_le_iff (hE : E ∈ codeConds V) (hE' : E' ∈ codeConds V) (h : Codes V E x)
    (h' : Codes V E' y) : (codedPoset V).Le E E' ↔ (smallPoset V).Le x y := by
  obtain ⟨-, -, x', hx, hx'⟩ := mem_codeConds.mp hE
  obtain ⟨-, -, y', hy, hy'⟩ := mem_codeConds.mp hE'
  obtain rfl := h.unique hx'
  obtain rfl := h'.unique hy'
  refine Iff.trans pair_mem_sep (Iff.trans ?_ small_le_iff.symm)
  constructor
  · rintro ⟨-, -, a, -, b, -, ha, hb, hab⟩
    obtain rfl := h.unique ha
    obtain rfl := h'.unique hb
    exact ⟨hx, hy, hab⟩
  · rintro ⟨-, -, hab⟩
    exact ⟨hE, hE', _, hx, _, hy, h, h', hab⟩

end TopologyByExample.Forcing.PartitionForcing.SmallTrees
