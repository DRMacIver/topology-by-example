/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Promise

/-!
# Adding uncountable antichains to all targets

Let `Q` be a ccc poset. A condition is a pair of a countable antichain `a` of nodes of targets and
a countable set `F` of conditional promises. We ask that some promise in `F` watches the tree of
each node of `a`, and that at some height above `a` each promise in `F` has room: every condition
of `Q` which is active for the promise has, for every finite set `E` of nodes, an extension which
puts into the promise a set which misses `E` and has no node above a node of `a`. The order is
reverse inclusion in both coordinates.

Every condition can be extended by a node of any given target above any given height.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit TreePoset

/-- The weakest condition `o` is active for `Z`, and every member of `Z` contains a node in the
tree of `c`. -/
def Watches (o Z c : ZFSet.{u}) : Prop :=
  (∃ v w, ZFSet.pair v w ∈ Z ∧ v = o) ∧ ∀ z ∈ Z, ∃ v w, z = ZFSet.pair v w ∧
    ∃ β s, w = ZFSet.pair β s ∧ ∃ d ∈ s, SameTree c d

/-- Each promise in `F` has room for `a` at the height `α`. The parameters are as in `IsProm`. -/
def Room (P L f a F α : ZFSet.{u}) : Prop :=
  ∀ Z ∈ F, ∀ E ∈ f, ∀ u ∈ P, Act L Z u → ∃ v ∈ P, ZFSet.pair v u ∈ L ∧ ∃ s ∈ f,
    On L Z v α s ∧ (∀ c ∈ s, c ∉ E) ∧ Free s a

/-- The requirements on the two coordinates of a condition. -/
def Good (P L o W f a F : ZFSet.{u}) : Prop :=
  (∀ c ∈ a, ∀ d ∈ a, NodeLe c d → c = d) ∧ (∀ c ∈ a, ∃ Z ∈ F, Watches o Z c) ∧
    ∃ α ∈ W, (∀ c ∈ a, LevLe c α) ∧ Room P L f a F α

section Bounded

/-- The relation `Watches` is bounded. -/
theorem pureDelta0_watches (o Z c : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Watches (ρ o) (ρ Z) (ρ c)) :=
  ((PureDelta0.bex_pair_mem Z (PureDelta0.eq 1 (o + 2))).and (.ball Z (.bex_pair 0 (.bex_pair 0
    (.bex 0 (pureDelta0_sameTree (c + 6) 0)))))).of_iff fun _ ↦ Iff.rfl

/-- The relation `Room` is bounded. -/
theorem pureDelta0_room (P L f a F α : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Room (ρ P) (ρ L) (ρ f) (ρ a) (ρ F) (ρ α)) :=
  (PureDelta0.ball F (.ball (f + 1) (.ball (P + 2) ((pureDelta0_act (L + 3) 2 0).imp
    (.bex (P + 3) ((PureDelta0.pair_mem 0 1 (L + 4)).and (.bex (f + 4)
      ((pureDelta0_on (L + 5) 4 1 (α + 5) 0).and ((PureDelta0.ball 0 (PureDelta0.mem 0 4).not).and
        (pureDelta0_free 0 (a + 5))))))))))).of_iff fun _ ↦ Iff.rfl

/-- The relation `Good` is bounded. -/
theorem pureDelta0_good (P L o W f a F : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Good (ρ P) (ρ L) (ρ o) (ρ W) (ρ f) (ρ a) (ρ F)) :=
  ((PureDelta0.ball a (PureDelta0.ball (a + 1) ((pureDelta0_nodeLe 1 0).imp
    (PureDelta0.eq 1 0)))).and ((PureDelta0.ball a (PureDelta0.bex (F + 1)
      (pureDelta0_watches (o + 2) 0 1))).and (PureDelta0.bex W ((PureDelta0.ball (a + 1)
        (pureDelta0_levLe 0 1)).and (pureDelta0_room (P + 1) (L + 1) (f + 1) (a + 1) (F + 1)
          0))))).of_iff fun _ ↦ Iff.rfl

end Bounded

variable (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)

/-- The set of conditions. -/
def conds : ZFSet.{u} :=
  ZFSet.pairSep (Good Q.P Q.le Q.one (aleph1In V) (tfins V Q)) (ctbl V (tnodes V Q))
    (ctbl V (proms V Q))

variable {V Q}
variable {T S x y c d e s t u v a b p q r w α β γ δ D E F G X Z θ K : ZFSet.{u}}

/-- The set of conditions is in the model. -/
theorem conds_mem : conds V Q ∈ V :=
  pairSep_mem (((pureDelta0_good 2 3 4 5 6 0 1).toDefinable2 (M := V)
    [Q.P, Q.le, Q.one, aleph1In V, tfins V Q] (by
      simp [Q.P_mem, Q.le_mem, Q.one_mem, aleph1In_mem, tfins_mem])).of_iff fun _ _ ↦ Iff.rfl)
        (ctbl_mem tnodes_mem) (ctbl_mem proms_mem)

/-- The defining property of the conditions. -/
theorem pair_mem_conds : ZFSet.pair a F ∈ conds V Q ↔
    (a ∈ V ∧ a ⊆ tnodes V Q ∧ IsCountableIn V a) ∧
      (F ∈ V ∧ F ⊆ proms V Q ∧ IsCountableIn V F) ∧
        Good Q.P Q.le Q.one (aleph1In V) (tfins V Q) a F := by
  rw [conds, pair_mem_sep, mem_ctbl tnodes_mem, mem_ctbl proms_mem]

/-- A condition is a pair. -/
theorem exists_of_mem_conds (hp : p ∈ conds V Q) : ∃ a F, p = ZFSet.pair a F := by
  obtain ⟨a, -, F, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
  exact ⟨a, F, rfl⟩

/-- The pair of empty sets is a condition. -/
theorem one_mem_conds : ZFSet.pair ∅ ∅ ∈ conds V Q :=
  pair_mem_conds.mpr ⟨⟨empty_mem V, ZFSet.empty_subset _, empty_countable⟩,
    ⟨empty_mem V, ZFSet.empty_subset _, empty_countable⟩,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    ZFSet.omega, omega_mem_aleph1In, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- A condition is below itself. -/
theorem condLe_refl (hp : p ∈ conds V Q) : CondLe p p := by
  obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hp
  exact condLe_pair.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩

variable (V Q) in
/-- The poset which adds an uncountable antichain to every target. -/
def targetPoset : ForcingPoset V where
  P := conds V Q
  le := ZFSet.pairSep CondLe (conds V Q) (conds V Q)
  one := ZFSet.pair ∅ ∅
  P_mem := conds_mem
  le_mem := pairSep_mem ((pureDelta0_condLe 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    conds_mem conds_mem
  one_mem := trans conds_mem (one_mem_conds (Q := Q))
  one_mem_P := one_mem_conds
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ pair_mem_sep.mpr ⟨hp, hp, condLe_refl hp⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, -, h₁⟩ := pair_mem_sep.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_sep.mp h'
    exact pair_mem_sep.mpr ⟨hp, hr, h₁.trans h₂⟩
  le_one := fun p hp ↦ by
    obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hp
    exact pair_mem_sep.mpr ⟨hp, one_mem_conds,
      condLe_pair.mpr ⟨ZFSet.empty_subset _, ZFSet.empty_subset _⟩⟩

/-- The order of the poset is `CondLe` between conditions. -/
theorem le_iff : (targetPoset V Q).Le p q ↔ p ∈ conds V Q ∧ q ∈ conds V Q ∧ CondLe p q :=
  pair_mem_sep

/-! ### Extending conditions -/

/-- Room passes to larger heights. -/
theorem Room.raise (h : Room Q.P Q.le (tfins V Q) a F α) (hF : F ⊆ proms V Q)
    (ha : ∀ e ∈ a, LevLe e α) (hβ : β ∈ aleph1In V) (hs : α ⊆ β) :
    Room Q.P Q.le (tfins V Q) a F β := by
  intro Z hZ E hE u hu hact
  obtain ⟨hEn, hEf⟩ := mem_tfins.mp hE
  obtain ⟨v, -, hv, s, hsf, hsZ, hsE, hsa⟩ := h Z hZ _ (cut_mem_tfins (γ := α)
    (target_of_mem hEn) (funs_of_nodes fun _ h ↦ tnodes_subset (hEn h)) hEf) u hu hact
  obtain ⟨hl, hex⟩ := prom_spec (hF hZ) hsZ
  obtain ⟨v', hv', t, ht, htZ, hts⟩ := hex β hβ hs
  refine ⟨v', hv'.mem_left, Q.le_trans hv' hv, t, ht, htZ, fun d hd hdE ↦ ?_,
    hsa.above ha hl (mem_fins.mp (tfins_subset ht)).1 hts⟩
  obtain ⟨c, hc, hcd⟩ := hts d hd
  exact hsE c hc (mem_cut.mpr ⟨(mem_fins.mp (tfins_subset hsf)).1 hc, hl c hc, d, hdE, hcd⟩)

/-- A conditional promise all of whose high members are free can be added to a condition. -/
theorem insert_promise (hQ : HasCCC V Q) (hp : ZFSet.pair a F ∈ conds V Q) (hZ : Z ∈ proms V Q)
    (hα : α ∈ aleph1In V) (hf : ∀ β ∈ aleph1In V, α ⊆ β → ∀ u s, On Q.le Z u β s → Free s a) :
    ZFSet.pair a (insert Z F) ∈ conds V Q := by
  obtain ⟨ha, ⟨hFV, hFp, hFc⟩, h₁, h₂, α₁, hα₁, hl, hs⟩ := pair_mem_conds.mp hp
  have hZV := (mem_proms.mp hZ).1
  obtain ⟨α₂, hα₂, hsp⟩ := exists_spread hQ hZ
  obtain ⟨β, hβ, h13, h23⟩ := exists_max hα₁ hα₂
  obtain ⟨γ, hγ, hβγ, hαγ⟩ := exists_max hβ hα
  refine pair_mem_conds.mpr ⟨ha, ⟨insert_mem hZV hFV, fun Y hY ↦ ?_,
    insert_countable hZV hFV hFc⟩, h₁, fun c hc ↦ ?_, γ, hγ, fun c hc ↦
      (hl c hc).mono fun _ h ↦ hβγ (h13 h), fun Y hY ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hY with rfl | hY
    exacts [hZ, hFp hY]
  · obtain ⟨Y, hY, h⟩ := h₂ c hc
    exact ⟨Y, ZFSet.mem_insert_of_mem _ hY, h⟩
  rcases ZFSet.mem_insert_iff.mp hY with rfl | hY
  swap
  · exact hs.raise hFp hl hγ (fun _ h ↦ hβγ (h13 h)) Y hY
  have hsp' : Room Q.P Q.le (tfins V Q) ∅ {Y} α₂ := fun W hW E hE u hu ha ↦ by
    obtain rfl := ZFSet.mem_singleton.mp hW
    obtain ⟨v, hv, hvu, s, hs, h, h'⟩ := hsp E hE u hu ha
    exact ⟨v, hv, hvu, s, hs, h, h', fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  intro E hE u hu hact
  obtain ⟨v, hv, hvu, s, hs, hsY, hsE, -⟩ := hsp'.raise
    (fun W hW ↦ ZFSet.mem_singleton.mp hW ▸ hZ) (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) hγ
    (fun _ h ↦ hβγ (h23 h)) Y (ZFSet.mem_singleton.mpr rfl) E hE u hu hact
  exact ⟨v, hv, hvu, s, hs, hsY, hsE, hf γ hγ hαγ v s hsY⟩

/-- The unconditional promise consisting of all nodes of a tree. -/
def whole (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) (T : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ v w, z = ZFSet.pair v w ∧ v = Q.one ∧ w ∈ single V T) (triples V Q)

/-- The defining property of `whole`. -/
theorem mem_whole (hT : T ∈ targets V Q) : ZFSet.pair v (ZFSet.pair β s) ∈ whole V Q T ↔
    v = Q.one ∧ ∃ x ∈ T, dom x = β ∧ s = {ZFSet.pair T x} := by
  have hTt := target_tree hT
  rw [whole, ZFSet.mem_sep, ← mem_single hTt]
  constructor
  · rintro ⟨-, _, _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · rintro ⟨rfl, h⟩
    refine ⟨?_, _, _, rfl, rfl, h⟩
    obtain ⟨x, hx, rfl, rfl⟩ := (mem_single hTt).mp h
    refine ZFSet.pair_mem_prod.mpr ⟨Q.one_mem_P, ZFSet.pair_mem_prod.mpr
      ⟨(mem_trees.mp hTt).2.isOrdinal_dom hx, mem_tfins.mpr ⟨fun d hd ↦ ?_, ?_⟩⟩⟩
    · exact ZFSet.mem_singleton.mp hd ▸ pair_mem_tnodes.mpr ⟨hT, hx⟩
    · exact (Set.finite_singleton (ZFSet.pair T x)).subset fun d hd ↦ ZFSet.mem_singleton.mp hd

/-- Every condition puts all nodes of the tree into the promise `whole`. -/
theorem on_whole (hT : T ∈ targets V Q) : On Q.le (whole V Q T) u β s ↔
    u ∈ Q.P ∧ ∃ x ∈ T, dom x = β ∧ s = {ZFSet.pair T x} := by
  constructor
  · rintro ⟨v, _, h, hu, rfl⟩
    exact ⟨ForcingPoset.Le.mem_left hu, ((mem_whole hT).mp h).2⟩
  · rintro ⟨hu, h⟩
    exact ⟨_, _, (mem_whole hT).mpr ⟨rfl, h⟩, Q.le_one u hu, rfl⟩

/-- `whole V Q T` is a conditional promise. -/
theorem whole_mem (hT : T ∈ targets V Q) : whole V Q T ∈ proms V Q := by
  have hTt := target_tree hT
  have hS := (mem_trees.mp hTt).2
  refine mem_proms.mpr ⟨sep_mem_of_definable (((PureDelta0.bex_pair 0
    ((PureDelta0.eq 1 3).and (PureDelta0.mem 0 4))).toDefinable1 (M := V) [Q.one, single V T]
      (by simp [Q.one_mem, trans TreePoset.proms_mem (single_mem hTt)])).of_iff
        fun _ _ ↦ Iff.rfl) triples_mem, ZFSet.sep_subset, fun u hu β hβ s hs h ↦ ?_⟩
  obtain ⟨-, x, hx, rfl, rfl⟩ := (on_whole hT).mp h
  refine ⟨fun c hc ↦ ZFSet.mem_singleton.mp hc ▸ lev_pair.mpr rfl, fun γ hγ hxγ ↦ ?_⟩
  obtain ⟨y, hy, hd, hxy⟩ := hS.2.2.2.2.1 x hx γ hγ hxγ
  have h' : On Q.le (whole V Q T) u γ {ZFSet.pair T y} := (on_whole hT).mpr ⟨hu, y, hy, hd, rfl⟩
  exact ⟨u, hu, Q.le_refl u hu, _, (mem_of_on ZFSet.sep_subset h').2, h', fun d hd ↦
    ⟨_, ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mp hd ▸ nodeLe_pair.mpr ⟨rfl, hxy⟩⟩⟩

/-- Every condition can be extended so as to watch a given target. -/
theorem exists_watch (hQ : HasCCC V Q) (hp : ZFSet.pair a F ∈ conds V Q) (hT : T ∈ targets V Q) :
    ∃ G, F ⊆ G ∧ ZFSet.pair a G ∈ conds V Q ∧ ∃ Z ∈ G, ∀ x, Watches Q.one Z (ZFSet.pair T x) := by
  have hw {Z x y} (h : Watches Q.one Z (ZFSet.pair T x)) : Watches Q.one Z (ZFSet.pair T y) :=
    ⟨h.1, fun z hz ↦ by
      obtain ⟨v, w, hv, β, s, he, d, hd, _, _, h', S, w, rfl, rfl⟩ := h.2 z hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
      exact ⟨v, _, hv, β, s, he, _, hd, sameTree_pair.mpr rfl⟩⟩
  by_cases h : ∃ x, ZFSet.pair T x ∈ a
  · obtain ⟨x, hx⟩ := h
    obtain ⟨Z, hZ, hZx⟩ := (pair_mem_conds.mp hp).2.2.2.1 _ hx
    exact ⟨F, fun _ h ↦ h, hp, Z, hZ, fun y ↦ hw hZx⟩
  push Not at h
  have hS := (mem_trees.mp (target_tree hT)).2
  obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty T).resolve_left hS.2.1
  refine ⟨insert (whole V Q T) F, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
    insert_promise hQ hp (whole_mem hT) omega_mem_aleph1In fun β _ _ u s hs c hc e he hec ↦ ?_, _,
      ZFSet.mem_insert _ _, fun y ↦ ⟨⟨_, _, (mem_whole hT).mpr ⟨rfl, x, hx, rfl, rfl⟩, rfl⟩,
        fun z hz ↦ ?_⟩⟩
  · obtain ⟨-, y, hy, -, rfl⟩ := (on_whole hT).mp hs
    obtain rfl := ZFSet.mem_singleton.mp hc
    obtain ⟨S, w, rfl, _, _, h', rfl, -⟩ := hec
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact h w he
  · obtain ⟨v, -, w, hw, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    obtain ⟨β, -, s, -, rfl⟩ := ZFSet.mem_prod.mp hw
    obtain ⟨-, w, hw, -, rfl⟩ := (mem_whole hT).mp hz
    exact ⟨v, _, rfl, β, _, rfl, _, ZFSet.mem_singleton.mpr rfl, sameTree_pair.mpr rfl⟩

/-- **High nodes.** Every condition can be extended by a node of a given target above a given
height. -/
theorem exists_node (hQ : HasCCC V Q) (hp : p ∈ conds V Q) (hT : T ∈ targets V Q)
    (hβ : β ∈ aleph1In V) : ∃ q, (targetPoset V Q).Le q p ∧ ∃ a F x, q = ZFSet.pair a F ∧
      ZFSet.pair T x ∈ a ∧ β ⊆ dom x := by
  obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hp
  obtain ⟨G, hFG, hq, Z, hZ, hw⟩ := exists_watch hQ hp hT
  obtain ⟨⟨haV, han, hac⟩, hG, h₁, h₂, α₁, hα₁, hl, hs⟩ := pair_mem_conds.mp hq
  obtain ⟨α, hα, h1α, hβα⟩ := exists_max hα₁ hβ
  have hl' (c) (hc : c ∈ a) : LevLe c α := (hl c hc).mono h1α
  have hs' := hs.raise hG.2.1 hl hα h1α
  have hact : Act Q.le Z Q.one := by
    obtain ⟨⟨v, w, h, rfl⟩, -⟩ := hw ∅
    exact ⟨_, w, h, Q.le_refl _ Q.one_mem_P⟩
  obtain ⟨u, -, -, s, hsf, hsZ, -, hsa⟩ := hs' Z hZ ∅ empty_mem_tfins _ Q.one_mem_P hact
  obtain ⟨v, _, hvZ, -, rfl⟩ := id hsZ
  obtain ⟨_, _, he, _, _, he', d, hd, hTd⟩ := (hw ∅).2 _ hvZ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  obtain ⟨_, _, h', S, x, rfl, rfl⟩ := hTd
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  have hdn := (mem_tfins.mp hsf).1 hd
  have hdl := (prom_spec (hG.2.1 hZ) hsZ).1 _ hd
  have hdV := trans tnodes_mem hdn
  set d := ZFSet.pair T x with hdd
  have hr : ZFSet.pair (insert d a) G ∈ conds V Q := by
    refine pair_mem_conds.mpr ⟨⟨insert_mem hdV haV, fun c hc ↦ ?_, insert_countable hdV haV hac⟩,
      hG, fun c hc e he hce ↦ ?_, fun c hc ↦ ?_, α, hα, fun c hc ↦ ?_, fun Y hY E hE u hu hY' ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
      exacts [hdn, han hc]
    · rcases ZFSet.mem_insert_iff.mp hc with rfl | hc <;>
        rcases ZFSet.mem_insert_iff.mp he with rfl | he
      · rfl
      · exact hce.eq (tnodes_subset (han he)) hdl (hl' e he)
      · exact (hsa _ hd c hc hce).elim
      · exact h₁ c hc e he hce
    · rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
      exacts [⟨Z, hZ, hw x⟩, h₂ c hc]
    · rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
      exacts [hdl.le, hl' c hc]
    · obtain ⟨hEn, hEf⟩ := mem_tfins.mp hE
      obtain ⟨v, hv, hvu, t, ht, htY, htE, hta⟩ := hs' Y hY (insert d E) (mem_tfins.mpr
        ⟨fun c hc ↦ by
          rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
          exacts [hdn, hEn hc], finite_insert hEf⟩) u hu hY'
      refine ⟨v, hv, hvu, t, ht, htY, fun c hc hcE ↦ htE c hc (ZFSet.mem_insert_of_mem _ hcE),
        fun c hc e he hec ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp he with rfl | he
      · have hcd := hec.eq (tnodes_subset ((mem_tfins.mp ht).1 hc)) hdl
          ((prom_spec (hG.2.1 hY) htY).1 c hc).le
        exact htE c hc (hcd ▸ ZFSet.mem_insert _ _)
      · exact hta c hc e he hec
  exact ⟨_, le_iff.mpr ⟨hr, hp, condLe_pair.mpr ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, hFG⟩⟩,
    _, _, x, rfl, ZFSet.mem_insert _ _, fun _ h ↦ (lev_pair.mp hdl).symm ▸ hβα h⟩

end TopologyByExample.Forcing.EightModels.Mixed
