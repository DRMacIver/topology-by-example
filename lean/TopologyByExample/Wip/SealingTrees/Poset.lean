/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Promise
public import TopologyByExample.Wip.SealingTrees.Extend

/-!
# The sealing poset of a tree

A condition is a triple `(c, d, Ψ)`, where `c` is a colouring of the part of `A` below the countable
ordinal `d`, and `Ψ` is a countable set of promises. A promise is a set of demands indexed by
countable ordinals which is kept by the colouring. The order is reverse inclusion in all three
coordinates. A generic filter gives a colouring of all of `A` which is injective on chains.

* `IsCond`, `conds`, `sealing`: the conditions and the poset;
* `exists_taller`: conditions of any height below a given one, so that finitely many given colours
  remain free wherever they are free;
* `exists_promises`: finitely many sets of demands with colours in a finite set, all of which are
  satisfied by the colouring, can be added to the promises.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber PPointLimit

/-! ### Components of a triple -/

open Classical in
/-- The first component of a pair. -/
def fstOf (x : ZFSet.{u}) : ZFSet.{u} :=
  if h : ∃ a b, x = ZFSet.pair a b then h.choose else ∅

open Classical in
/-- The second component of a pair. -/
def sndOf (x : ZFSet.{u}) : ZFSet.{u} :=
  if h : ∃ b a, x = ZFSet.pair a b then h.choose else ∅

/-- The colouring of a condition. -/
def col (p : ZFSet.{u}) : ZFSet.{u} := fstOf p

/-- The height of a condition. -/
def hgt (p : ZFSet.{u}) : ZFSet.{u} := fstOf (sndOf p)

/-- The promises of a condition. -/
def pro (p : ZFSet.{u}) : ZFSet.{u} := sndOf (sndOf p)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A D E F G H K W Z a b c d e p q r s t u v m n x y θ Ψ : ZFSet.{u}}

@[simp] theorem fstOf_pair : fstOf (ZFSet.pair a b) = a := by
  have h : ∃ a' b', ZFSet.pair a b = ZFSet.pair a' b' := ⟨a, b, rfl⟩
  rw [fstOf, dite_eq_left h]
  exact (ZFSet.pair_inj.mp h.choose_spec.choose_spec).1.symm

@[simp] theorem sndOf_pair : sndOf (ZFSet.pair a b) = b := by
  have h : ∃ b' a', ZFSet.pair a b = ZFSet.pair a' b' := ⟨b, a, rfl⟩
  rw [sndOf, dite_eq_left h]
  exact (ZFSet.pair_inj.mp h.choose_spec.choose_spec).2.symm

@[simp] theorem col_mk : col (ZFSet.pair c (ZFSet.pair d Ψ)) = c := fstOf_pair

@[simp] theorem hgt_mk : hgt (ZFSet.pair c (ZFSet.pair d Ψ)) = d := by simp [hgt]

@[simp] theorem pro_mk : pro (ZFSet.pair c (ZFSet.pair d Ψ)) = Ψ := by simp [pro]

theorem fstOf_mem (hx : x ∈ V) : fstOf x ∈ V := by
  by_cases h : ∃ a b, x = ZFSet.pair a b
  · obtain ⟨a, b, rfl⟩ := h
    exact fstOf_pair ▸ fst_mem (singleton_mem hx) (ZFSet.mem_singleton.mpr rfl)
  · rw [fstOf, dite_eq_right h]
    exact empty_mem V

theorem sndOf_mem (hx : x ∈ V) : sndOf x ∈ V := by
  by_cases h : ∃ b a, x = ZFSet.pair a b
  · obtain ⟨b, a, rfl⟩ := h
    exact sndOf_pair ▸ snd_mem (singleton_mem hx) (ZFSet.mem_singleton.mpr rfl)
  · rw [sndOf, dite_eq_right h]
    exact empty_mem V

section Terms

variable {f : (ℕ → ZFSet.{u}) → ZFSet.{u}}

private theorem pair_parts (h : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V :=
  parts_mem (singleton_mem h) (ZFSet.mem_singleton.mpr rfl)

theorem defTerm_fstOf (h : DefTerm V f) : DefTerm V fun ρ ↦ fstOf (f ρ) := by
  have h' : Definable2 V fun y x ↦ (∃ b ∈ V, x = ZFSet.pair y b) ∨
      (¬ ∃ a ∈ V, ∃ b ∈ V, x = ZFSet.pair a b) ∧ y = ∅ := by zfdef
  refine DefTerm.app1 (h'.of_iff fun ρ hρ ↦ ?_) (fun _ ↦ fstOf_mem) h
  constructor
  · rintro (⟨b, -, h⟩ | ⟨h, h0⟩)
    · rw [h, fstOf_pair]
    · rw [h0, fstOf, dite_eq_right]
      rintro ⟨a, b, he⟩
      have hp := pair_parts (V := V) (he ▸ hρ 1)
      exact h ⟨a, hp.1, b, hp.2, he⟩
  · intro h
    by_cases h' : ∃ a b, ρ 1 = ZFSet.pair a b
    · obtain ⟨a, b, he⟩ := h'
      refine .inl ⟨b, (pair_parts (V := V) (he ▸ hρ 1)).2, ?_⟩
      rw [h, he, fstOf_pair]
    · refine .inr ⟨fun ⟨a, _, b, _, he⟩ ↦ h' ⟨a, b, he⟩, ?_⟩
      rw [h, fstOf, dite_eq_right h']

theorem defTerm_sndOf (h : DefTerm V f) : DefTerm V fun ρ ↦ sndOf (f ρ) := by
  have h' : Definable2 V fun y x ↦ (∃ a ∈ V, x = ZFSet.pair a y) ∨
      (¬ ∃ a ∈ V, ∃ b ∈ V, x = ZFSet.pair a b) ∧ y = ∅ := by zfdef
  refine DefTerm.app1 (h'.of_iff fun ρ hρ ↦ ?_) (fun _ ↦ sndOf_mem) h
  constructor
  · rintro (⟨b, -, h⟩ | ⟨h, h0⟩)
    · rw [h, sndOf_pair]
    · rw [h0, sndOf, dite_eq_right]
      rintro ⟨b, a, he⟩
      have hp := pair_parts (V := V) (he ▸ hρ 1)
      exact h ⟨a, hp.1, b, hp.2, he⟩
  · intro h
    by_cases h' : ∃ b a, ρ 1 = ZFSet.pair a b
    · obtain ⟨b, a, he⟩ := h'
      refine .inl ⟨a, (pair_parts (V := V) (he ▸ hρ 1)).1, ?_⟩
      rw [h, he, sndOf_pair]
    · refine .inr ⟨fun ⟨a, _, b, _, he⟩ ↦ h' ⟨b, a, he⟩, ?_⟩
      rw [h, sndOf, dite_eq_right h']

theorem defTerm_col (h : DefTerm V f) : DefTerm V fun ρ ↦ col (f ρ) := defTerm_fstOf h

theorem defTerm_hgt (h : DefTerm V f) : DefTerm V fun ρ ↦ hgt (f ρ) :=
  defTerm_fstOf (defTerm_sndOf h)

theorem defTerm_pro (h : DefTerm V f) : DefTerm V fun ρ ↦ pro (f ρ) :=
  defTerm_sndOf (defTerm_sndOf h)

end Terms

/-! ### Conditions -/

variable (V T A) in
/-- The conditions of the sealing poset. -/
structure IsCond (p : ZFSet.{u}) : Prop where
  /-- A condition is a triple. -/
  eq : p = ZFSet.pair (col p) (ZFSet.pair (hgt p) (pro p))
  /-- The first component is a colouring. -/
  col_mem : col p ∈ V
  /-- The first component is a colouring. -/
  colouring : Colouring V T A (col p) (hgt p)
  /-- The height is a countable ordinal. -/
  hgt_mem : hgt p ∈ aleph1In V
  /-- The set of promises belongs to the model. -/
  pro_mem : pro p ∈ V
  /-- The set of promises is countable. -/
  countable : IsCountableIn V (pro p)
  /-- Promises consist of pairs of countable ordinals and demands. -/
  sub : ∀ Z ∈ pro p, Z ⊆ ZFSet.prod (aleph1In V) (Dem V)
  /-- The promises are kept. -/
  keeps : ∀ Z ∈ pro p, Keeps V T A (col p) (hgt p) Z

theorem isCond_mk : IsCond V T A (ZFSet.pair c (ZFSet.pair d Ψ)) ↔ c ∈ V ∧ Colouring V T A c d ∧
    d ∈ aleph1In V ∧ Ψ ∈ V ∧ IsCountableIn V Ψ ∧
      (∀ Z ∈ Ψ, Z ⊆ ZFSet.prod (aleph1In V) (Dem V)) ∧ ∀ Z ∈ Ψ, Keeps V T A c d Z := by
  constructor
  · rintro ⟨-, h1, h2, h3, h4, h5, h6, h7⟩
    simp only [col_mk, hgt_mk, pro_mk] at h1 h2 h3 h4 h5 h6 h7
    exact ⟨h1, h2, h3, h4, h5, h6, h7⟩
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    exact ⟨by simp only [col_mk, hgt_mk, pro_mk], by simpa only [col_mk],
      by simpa only [col_mk, hgt_mk], by simpa only [hgt_mk], by simpa only [pro_mk],
      by simpa only [pro_mk], by simpa only [pro_mk], by simpa only [col_mk, hgt_mk, pro_mk]⟩

/-- The condition `p` is stronger than `q`: all three components are larger. -/
def Str (p q : ZFSet.{u}) : Prop := col q ⊆ col p ∧ hgt q ⊆ hgt p ∧ pro q ⊆ pro p

theorem Str.refl : Str p p := ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h ↦ h⟩

theorem Str.trans (h : Str p q) (h' : Str q r) : Str p r :=
  ⟨fun _ hx ↦ h.1 (h'.1 hx), fun _ hx ↦ h.2.1 (h'.2.1 hx), fun _ hx ↦ h.2.2 (h'.2.2 hx)⟩

theorem definable_str : Definable2 V Str := by
  have h : Definable2 V fun p q ↦ col q ⊆ col p ∧ hgt q ⊆ hgt p ∧ pro q ⊆ pro p := by
    exact (DefinablePred.subset' (defTerm_col (.var 1)) (defTerm_col (.var 0))).and
      ((DefinablePred.subset' (defTerm_hgt (.var 1)) (defTerm_hgt (.var 0))).and
        (DefinablePred.subset' (defTerm_pro (.var 1)) (defTerm_pro (.var 0))))
  exact h

theorem definable_isCond (hT : T ∈ V) (hA : A ∈ V) : Definable1 V (IsCond V T A) := by
  have hD := dem_mem (V := V)
  have hP := prod_mem (aleph1In_mem (M := V)) hD
  have h : Definable1 V fun p ↦ p = ZFSet.pair (col p) (ZFSet.pair (hgt p) (pro p)) ∧
      Colouring V T A (col p) (hgt p) ∧ hgt p ∈ aleph1In V ∧ IsCountableIn V (pro p) ∧
      (∀ Z ∈ pro p, Z ⊆ ZFSet.prod (aleph1In V) (Dem V)) ∧
      ∀ Z ∈ pro p, Keeps V T A (col p) (hgt p) Z := by
    tvdef [defTerm_col, defTerm_hgt, defTerm_pro, definable_colouring hT hA,
      definable_keeps hT hA, definable1_isCountableIn]
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨h1, h2, h3, h4, h5, h6⟩ ↦ ⟨h1, fstOf_mem (hρ 0), h2, h3,
    sndOf_mem (sndOf_mem (hρ 0)), h4, h5, h6⟩, fun h ↦ ⟨h.eq, h.colouring, h.hgt_mem,
      h.countable, h.sub, h.keeps⟩⟩

variable (V T A) in
/-- The set of conditions. -/
def conds : ZFSet.{u} := ZFSet.sep (IsCond V T A)
  (ZFSet.prod (powersetIn V (ZFSet.prod A ZFSet.omega)) (ZFSet.prod (aleph1In V)
    (powersetIn V (powersetIn V (ZFSet.prod (aleph1In V) (Dem V))))))

theorem conds_mem (hT : T ∈ V) (hA : A ∈ V) : conds V T A ∈ V :=
  sep_mem_of_definable (definable_isCond hT hA) (prod_mem (powersetIn_mem (prod_mem hA omega_mem))
    (prod_mem aleph1In_mem (powersetIn_mem (powersetIn_mem (prod_mem aleph1In_mem dem_mem)))))

theorem mem_conds (hA : A ∈ V) : p ∈ conds V T A ↔ IsCond V T A p := by
  refine ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨?_, h⟩⟩
  have hP := prod_mem (aleph1In_mem (M := V)) dem_mem
  rw [h.eq, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, mem_powersetIn (prod_mem hA omega_mem),
    mem_powersetIn (powersetIn_mem hP)]
  refine ⟨⟨h.col_mem, fun z hz ↦ ?_⟩, h.hgt_mem, h.pro_mem, fun Z hZ ↦
    (mem_powersetIn hP).mpr ⟨TransitiveModel.trans h.pro_mem hZ, h.sub Z hZ⟩⟩
  obtain ⟨s, hs, n, hn, rfl, -⟩ := h.colouring.pairs z hz
  exact ZFSet.pair_mem_prod.mpr ⟨hs, hn⟩

/-- The empty condition. -/
def top : ZFSet.{u} := ZFSet.pair ∅ (ZFSet.pair ∅ ∅)

theorem isCond_top : IsCond V T A top := by
  have hf {t n : ZFSet.{u}} : Fre T ∅ t n := fun s _ h ↦ ZFSet.notMem_empty _ h
  have h0 := empty_mem V
  refine isCond_mk.mpr ⟨h0, ⟨by simp, by simp, by simp, by simp, fun t _ m hm ↦ ?_⟩,
    isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In ZFSet.omega_zero, h0,
    isCountableIn_of_subset h0 omega_mem (ZFSet.empty_subset _) isCountableIn_omega,
    by simp, by simp⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  exact ⟨_, zfNat_mem_omega (k + 1), zfNat_mem_iff.mpr (Nat.lt_succ_self k), hf⟩

/-- The sealing poset. -/
def sealing (hT : T ∈ V) (hA : A ∈ V) : ForcingPoset V where
  P := conds V T A
  le := ZFSet.pairSep Str (conds V T A) (conds V T A)
  one := top
  P_mem := conds_mem hT hA
  le_mem := pairSep_mem definable_str (conds_mem hT hA) (conds_mem hT hA)
  one_mem := TransitiveModel.trans (conds_mem hT hA) ((mem_conds hA).mpr isCond_top)
  one_mem_P := (mem_conds hA).mpr isCond_top
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ TreePoset.pair_mem_sep.mpr ⟨hp, hp, .refl⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, -, h₁⟩ := TreePoset.pair_mem_sep.mp h
    obtain ⟨-, hr, h₂⟩ := TreePoset.pair_mem_sep.mp h'
    exact TreePoset.pair_mem_sep.mpr ⟨hp, hr, h₁.trans h₂⟩
  le_one := fun p hp ↦ TreePoset.pair_mem_sep.mpr ⟨hp, (mem_conds hA).mpr isCond_top, by
    simp [top, Str]⟩

theorem sealing_le (hT : T ∈ V) (hA : A ∈ V) :
    (sealing hT hA).Le p q ↔ IsCond V T A p ∧ IsCond V T A q ∧ Str p q := by
  rw [← mem_conds hA, ← mem_conds hA]
  exact TreePoset.pair_mem_sep

/-! ### Reflecting large sets of demands -/

/-- Either `W` has no demand of index above `y`, or no finitely many nodes outside `y` kill the late
demands in `W`. -/
def Done (V : Set ZFSet.{u}) [TransitiveModel V] (T A W y : ZFSet.{u}) : Prop :=
  (∀ b ∈ aleph1In V, y ∈ b → ∀ u ∈ Dem V, ZFSet.pair b u ∉ W) ∨ Lives V T A W y

theorem exists_done (hT : IsTree V T A) (hW : W ∈ V) : ∃ y ∈ aleph1In V, Done V T A W y := by
  by_cases h : Often V fun b u ↦ ZFSet.pair b u ∈ W
  · exact (exists_lives hT hW h).imp fun _ h ↦ ⟨h.1, .inr h.2⟩
  · unfold Often at h
    push Not at h
    exact h.imp fun _ h ↦ ⟨h.1, .inl h.2⟩

/-- A definable family of sets of demands, with parameters in `X`, can be reflected: if `K` is an
elementary submodel containing a certain set, and a member of the family with parameter in `K` has a
demand of index at least the height of `K`, then it is not killed by finitely many nodes outside
this height. -/
theorem exists_code (hT : IsTree V T A) {X : ZFSet.{u}} (hX : X ∈ V)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 V R) :
    ∃ M ∈ V, ∀ θ K, Model V θ K → M ∈ K → aleph1In V ∈ K → ∀ x ∈ K, x ∈ X →
      (∃ b ∈ aleph1In V, b ∉ Model.height V K ∧ ∃ u ∈ Dem V, R x b u) →
      ∃ W ∈ V, (∀ b ∈ aleph1In V, ∀ u ∈ Dem V, ZFSet.pair b u ∈ W ↔ R x b u) ∧
        Lives V T A W (Model.height V K) := by
  have hD := dem_mem (V := V)
  have hFA := fin_mem hT.A_mem
  have hki := definable_kills hT.T_mem
  have hdone : Definable2 V (Done V T A) := by
    unfold Done Lives Often
    tvdef [hki]
  let Q (x y : ZFSet.{u}) := ∃ W ∈ V, (∀ b ∈ aleph1In V, ∀ u ∈ Dem V,
    ZFSet.pair b u ∈ W ↔ R x b u) ∧ Done V T A W y
  have hQ : Definable2 V Q := by tvdef [hR, hdone]
  refine ⟨ZFSet.pairSep Q X (aleph1In V), pairSep_mem hQ hX aleph1In_mem,
    fun θ K hK hM hΩ x hx hxX ⟨b, hb, hbK, u, hu, hbu⟩ ↦ ?_⟩
  have hW : ZFSet.pairSep (R x) (aleph1In V) (Dem V) ∈ V := by
    have hxV := TransitiveModel.trans hX hxX
    exact pairSep_mem (by tvdef [hR]) aleph1In_mem hD
  obtain ⟨y, hyK, hy, W, hW, hWR, h⟩ := hK.pick_rel hΩ hM hx hxX (by
    obtain ⟨y, hy, h⟩ := exists_done hT hW
    exact ⟨y, hy, _, hW, fun b hb u hu ↦ by 
      rw [TreePoset.pair_mem_sep, and_iff_right hb, and_iff_right hu], h⟩)
  have hyh : y ∈ Model.height V K := ZFSet.mem_inter.mpr ⟨hyK, hy⟩
  refine ⟨W, hW, hWR, ?_⟩
  rcases h with h | h
  · have hyb := ((subset_or_mem hK.height_mem hb).resolve_right hbK) hyh
    exact (h b hb hyb u hu ((hWR b hb u hu).mpr hbu)).elim
  · exact h.mono ((isOrdinal_aleph1In.mem hK.height_mem).isTransitive _ hyh)

/-! ### Extending conditions -/

/-- **Conditions of large height.** Finitely many given colours remain free wherever they are
free. -/
theorem exists_taller (hT : IsTree V T A) (hp : IsCond V T A p) (hE : E ∈ fins V ZFSet.omega)
    (ha : a ∈ aleph1In V) : ∃ q, IsCond V T A q ∧ Str q p ∧ pro q = pro p ∧ a ⊆ hgt q ∧
      ∀ t, ∀ n ∈ E, Fre T (col p) t n → Fre T (col q) t n := by
  have hFA := fin_mem hT.A_mem
  have hFω := fin_mem (V := V) omega_mem
  have hcV := hp.col_mem
  have hav := definable_avoid hT.T_mem
  have hki := definable_kills hT.T_mem
  let R (x b u : ZFSet.{u}) := ∃ Z ∈ V, ∃ G ∈ V, ∃ B ∈ V, x = ZFSet.pair Z (ZFSet.pair G B) ∧
    ZFSet.pair b u ∈ Z ∧ Avoid T (col p) u ∧ ¬ Kills T G u ∧
      ∀ v ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair v n ∈ u → n ∈ B
  have hR : Definable3 V R := by tvdef [hav, hki]
  obtain ⟨M, hM, hMK⟩ := exists_code hT (X := ZFSet.prod (pro p) (ZFSet.prod (fins V A)
    (fins V ZFSet.omega))) (prod_mem hp.pro_mem (prod_mem hFA hFω)) hR
  obtain ⟨θ, K, hK, hl⟩ := TreePoset.exists_model_list (V := V)
    [M, aleph1In V, pro p, hgt p, a] (by
      simp [hM, aleph1In_mem, hp.pro_mem, TransitiveModel.trans aleph1In_mem hp.hgt_mem,
        TransitiveModel.trans aleph1In_mem ha])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨hMK', hΩ, hΨK, hdK, haK⟩ := hl
  have he := hK.height_mem
  have hsub {x : ZFSet.{u}} (hxK : x ∈ K) (hx : x ∈ aleph1In V) : x ⊆ Model.height V K :=
    (isOrdinal_aleph1In.mem he).isTransitive _ (ZFSet.mem_inter.mpr ⟨hxK, hx⟩)
  obtain ⟨c, hcV', hc, hcc, hck, hcf⟩ := exists_colouring hT hp.col_mem hp.colouring hp.hgt_mem he
    (hsub hdK hp.hgt_mem) hp.pro_mem hp.countable hE fun Z hZ G hG hGe ↦ by
      obtain ⟨b, hb, heb, u, hu, hbu, h1, h2⟩ := hp.keeps Z hZ G hG (fun r hr ↦ (hGe r hr).1) _ he
      obtain ⟨B, hB, hBm⟩ := exists_ran aleph1In_mem hu
      have hZK := hK.countable_subset hΨK hp.countable hZ
      have hGK : G ∈ K := hK.finite_mem hΩ ((mem_fin hT.A_mem).mp hG).2
        fun r hr ↦ (ZFSet.mem_inter.mp (hGe r hr).2).1
      have hBK : B ∈ K := hK.finite_mem hΩ ((mem_fin omega_mem).mp hB).2 fun n hn ↦
        hK.countable_subset (hK.omega_mem hΩ) isCountableIn_omega
          (((mem_fin omega_mem).mp hB).1 hn)
      have hZV := hK.trans hZK
      have hGV := hK.trans hGK
      have hBV := hK.trans hBK
      obtain ⟨W, hW, hWR, hWl⟩ := hMK θ K hK hMK' hΩ _ (hK.pair hZK (hK.pair hGK hBK))
        (ZFSet.pair_mem_prod.mpr ⟨hZ, ZFSet.pair_mem_prod.mpr ⟨hG, hB⟩⟩)
        ⟨b, hb, fun h ↦ ZFSet.mem_asymm h heb, u, hu, Z, hZV, G, hGV, B, hBV, rfl, hbu, h1, h2,
          fun v _ n _ hn ↦ (hBm n).mpr ⟨v, hn⟩⟩
      refine ⟨W, hW, B, hB, fun b hb u hu h ↦ ?_, hWl⟩
      obtain ⟨Z', -, G', -, B', -, h3, h⟩ := (hWR b hb u hu).mp h
      obtain ⟨rfl, h4⟩ := ZFSet.pair_inj.mp h3
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
      exact h
  refine ⟨ZFSet.pair c (ZFSet.pair (Model.height V K) (pro p)), isCond_mk.mpr ⟨hcV', hc, he,
    hp.pro_mem, hp.countable, hp.sub, hck⟩, ?_⟩
  simp only [Str, col_mk, hgt_mk, pro_mk]
  exact ⟨⟨hcc, hsub hdK hp.hgt_mem, fun _ h ↦ h⟩, trivial, hsub haK ha, hcf⟩

/-- A set of demands with colours in a finite set which the colouring satisfies can be added to
the promises. -/
theorem exists_promise (hT : IsTree V T A) (hp : IsCond V T A p) (hE : E ∈ fins V ZFSet.omega)
    (hZ : Z ∈ V) (hZs : Z ⊆ ZFSet.prod (aleph1In V) (Dem V))
    (ho : Often V fun b u ↦ ZFSet.pair b u ∈ Z)
    (hc : ∀ b u, ZFSet.pair b u ∈ Z → Avoid T (col p) u ∧ ∀ v n, ZFSet.pair v n ∈ u → n ∈ E) :
    ∃ q, IsCond V T A q ∧ Str q p ∧ Z ∈ pro q ∧
      ∀ t, ∀ n ∈ E, Fre T (col p) t n → Fre T (col q) t n := by
  obtain ⟨a, ha, hl⟩ := exists_lives hT hZ ho
  obtain ⟨q, hq, hqp, hpr, haq, hf⟩ := exists_taller hT hp hE ha
  refine ⟨ZFSet.pair (col q) (ZFSet.pair (hgt q) (insert Z (pro q))), isCond_mk.mpr
    ⟨hq.col_mem, hq.colouring, hq.hgt_mem, insert_mem hZ hq.pro_mem,
      isCountableIn_insert hZ hq.pro_mem hq.countable, fun Y hY ↦ ?_, fun Y hY ↦ ?_⟩, ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hY with rfl | hY
    exacts [hZs, hq.sub Y hY]
  · rcases ZFSet.mem_insert_iff.mp hY with rfl | hY
    · refine fun G hG hGd ↦ ((hl.mono haq) G hG hGd).mono fun b _ u _ h ↦ ⟨h.1, ?_, h.2⟩
      obtain ⟨h1, h2⟩ := hc b u h.1
      exact avoid_iff.mpr fun v n hn ↦ hf v n (h2 v n hn) (avoid_iff.mp h1 v n hn)
    · exact hq.keeps Y hY
  · simp only [Str, col_mk, hgt_mk, pro_mk]
    exact ⟨⟨hqp.1, hqp.2.1, fun _ h ↦ ZFSet.mem_insert_of_mem _ (hqp.2.2 h)⟩,
      ZFSet.mem_insert _ _, hf⟩

/-- Finitely many sets of demands with colours in a finite set which the colouring satisfies can be
added to the promises. -/
theorem exists_promises (hT : IsTree V T A) (hp : IsCond V T A p) (hE : E ∈ fins V ZFSet.omega)
    {S : Set ZFSet.{u}} (hS : S.Finite)
    (h : ∀ Z ∈ S, Z ∈ V ∧ Z ⊆ ZFSet.prod (aleph1In V) (Dem V) ∧
      (Often V fun b u ↦ ZFSet.pair b u ∈ Z) ∧ ∀ b u, ZFSet.pair b u ∈ Z → Avoid T (col p) u ∧
        ∀ v n, ZFSet.pair v n ∈ u → n ∈ E) :
    ∃ q, IsCond V T A q ∧ Str q p ∧ (∀ Z ∈ S, Z ∈ pro q) ∧
      ∀ t, ∀ n ∈ E, Fre T (col p) t n → Fre T (col q) t n := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨p, hp, .refl, fun _ h ↦ h.elim, fun _ _ _ h ↦ h⟩
  | @insert Z S _ _ ih =>
    obtain ⟨q, hq, hqp, hS, hf⟩ := ih fun Y hY ↦ h Y (.inr hY)
    obtain ⟨h1, h2, h3, h4⟩ := h Z (.inl rfl)
    obtain ⟨r, hr, hrq, hZ, hf'⟩ := exists_promise hT hq hE h1 h2 h3 fun b u hbu ↦
      ⟨avoid_iff.mpr fun v n hn ↦ hf v n ((h4 b u hbu).2 v n hn)
        (avoid_iff.mp (h4 b u hbu).1 v n hn), (h4 b u hbu).2⟩
    refine ⟨r, hr, hrq.trans hqp, ?_, fun t n hn h ↦ hf' t n hn (hf t n hn h)⟩
    rintro Y (rfl | hY)
    exacts [hZ, hrq.2.2 (hS Y hY)]

end TopologyByExample.Forcing.SealingTree
