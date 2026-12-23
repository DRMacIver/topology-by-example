/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Promise

/-!
# The poset giving every Souslin tree an uncountable antichain

A condition is a pair of a countable antichain `a` of nodes and a countable set `F` of promises.
We ask that some promise in `F` watches the tree of each node of `a`, and that at some height
above `a` each promise in `F` has, for every finite set `E` of nodes, a member which misses `E`
and has no node above a node of `a`. The order is reverse inclusion in both coordinates.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel PPointLimit

/-- Every member of `Z` contains a node in the tree of `c`. -/
def Watches (Z c : ZFSet.{u}) : Prop :=
  ∀ z ∈ Z, ∃ β s, z = ZFSet.pair β s ∧ ∃ d ∈ s, SameTree c d

variable (V : Set ZFSet.{u}) [TransitiveModel V]

/-- The set of promises. -/
def proms : ZFSet.{u} :=
  ZFSet.sep (IsPromise V) (powersetIn V (ZFSet.prod (aleph1In V) (fins V)))

/-- Each promise in `F` has, at height `α`, members free of `a` which miss any given finite set. -/
def Spread (a F α : ZFSet.{u}) : Prop :=
  ∀ Z ∈ F, ∀ E ∈ fins V, ∃ s ∈ fins V, ZFSet.pair α s ∈ Z ∧ (∀ c ∈ s, c ∉ E) ∧ Free s a

/-- The requirements on the two coordinates of a condition. -/
def Good (a F : ZFSet.{u}) : Prop :=
  (∀ c ∈ a, ∀ d ∈ a, NodeLe c d → c = d) ∧ (∀ c ∈ a, ∃ Z ∈ F, Watches Z c) ∧
    ∃ α ∈ aleph1In V, (∀ c ∈ a, LevLe c α) ∧ Spread V a F α

/-- The countable subsets of `X`. -/
def ctbl (X : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (IsCountableIn V) (powersetIn V X)

/-- The set of conditions. -/
def conds : ZFSet.{u} := ZFSet.pairSep (Good V) (ctbl V (nodes V)) (ctbl V (proms V))

/-- Both coordinates grow. -/
def CondLe (p q : ZFSet.{u}) : Prop :=
  ∃ a F, p = ZFSet.pair a F ∧ ∃ b G, q = ZFSet.pair b G ∧ b ⊆ a ∧ G ⊆ F

variable {V}
variable {T S x y c d e s t r a b α β γ δ X Z θ K E F G p q : ZFSet.{u}}

/-! ### Bounded definitions -/

/-- The relation `Watches` is bounded. -/
theorem pureDelta0_watches (i j : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Watches (ρ i) (ρ j)) :=
  (PureDelta0.ball i (PureDelta0.bex_pair 0
    (PureDelta0.bex 0 (pureDelta0_sameTree (j + 4) 0)))).of_iff fun _ ↦ Iff.rfl

/-- The bounded form of being a promise, with `ω₁` and the finite sets of nodes as parameters. -/
theorem pureDelta0_isPromise (w f z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ β ∈ ρ w, ∀ s ∈ ρ f, ZFSet.pair β s ∈ ρ z → (∀ c ∈ s, Lev c β) ∧
      ∀ γ ∈ ρ w, β ⊆ γ → ∃ t ∈ ρ f, ZFSet.pair γ t ∈ ρ z ∧ Above t s) :=
  (PureDelta0.ball w (PureDelta0.ball (f + 1) ((PureDelta0.pair_mem 1 0 (z + 2)).imp
    ((PureDelta0.ball 0 (pureDelta0_lev 0 2)).and (PureDelta0.ball (w + 2)
      ((PureDelta0.subset 2 0).imp (PureDelta0.bex (f + 3)
        ((PureDelta0.pair_mem 1 0 (z + 4)).and (pureDelta0_above 0 2))))))))).of_iff
          fun _ ↦ Iff.rfl

/-- The bounded form of the spreading condition. -/
theorem pureDelta0_spread (f a F α : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ Z ∈ ρ F, ∀ E ∈ ρ f, ∃ s ∈ ρ f, ZFSet.pair (ρ α) s ∈ Z ∧ (∀ c ∈ s, c ∉ E) ∧
      Free s (ρ a)) :=
  (PureDelta0.ball F (PureDelta0.ball (f + 1) (PureDelta0.bex (f + 2)
    ((PureDelta0.pair_mem (α + 3) 0 2).and ((PureDelta0.ball 0 (PureDelta0.mem 0 2).not).and
      (pureDelta0_free 0 (a + 3))))))).of_iff fun _ ↦ Iff.rfl

/-- The order of conditions is bounded. -/
theorem pureDelta0_condLe (i j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ CondLe (ρ i) (ρ j)) :=
  (PureDelta0.bex_pair i (PureDelta0.bex_pair (j + 2)
    ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2)))).of_iff fun _ ↦ Iff.rfl

/-! ### Membership -/

/-- The set containing all promises as subsets is in the model. -/
theorem prod_mem' : ZFSet.prod (aleph1In V) (fins V) ∈ V := prod_mem aleph1In_mem fins_mem

/-- The defining property of the promises. -/
theorem mem_proms : Z ∈ proms V ↔ Z ∈ V ∧ Z ⊆ ZFSet.prod (aleph1In V) (fins V) ∧
    IsPromise V Z := by
  rw [proms, ZFSet.mem_sep, mem_powersetIn prod_mem', and_assoc]

/-- The set of promises is in the model. -/
theorem proms_mem : proms V ∈ V :=
  sep_mem_of_definable (((pureDelta0_isPromise 1 2 0).toDefinable1 (M := V)
    [aleph1In V, fins V] (by simp [aleph1In_mem, fins_mem])).of_iff fun _ _ ↦ Iff.rfl)
      (powersetIn_mem prod_mem')

/-- The elements of `ctbl V X` are the countable subsets of `X` in the model. -/
theorem mem_ctbl (hX : X ∈ V) : a ∈ ctbl V X ↔ a ∈ V ∧ a ⊆ X ∧ IsCountableIn V a := by
  rw [ctbl, ZFSet.mem_sep, mem_powersetIn hX, and_assoc]

/-- The set of countable subsets is in the model. -/
theorem ctbl_mem (hX : X ∈ V) : ctbl V X ∈ V :=
  sep_mem_of_definable definable1_isCountableIn (powersetIn_mem hX)

/-- The relation between the two parts of a condition is definable. -/
theorem definable2_good : Definable2 V (Good V) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      (∀ c ∈ ρ 0, ∀ d ∈ ρ 0, NodeLe c d → c = d) ∧ (∀ c ∈ ρ 0, ∃ Z ∈ ρ 1, Watches Z c) ∧
      ∃ α ∈ ρ 2, (∀ c ∈ ρ 0, LevLe c α) ∧ ∀ Z ∈ ρ 1, ∀ E ∈ ρ 3, ∃ s ∈ ρ 3,
        ZFSet.pair α s ∈ Z ∧ (∀ c ∈ s, c ∉ E) ∧ Free s (ρ 0)) :=
    (PureDelta0.ball 0 (PureDelta0.ball 1 ((pureDelta0_nodeLe 1 0).imp
      (PureDelta0.eq 1 0)))).and ((PureDelta0.ball 0 (PureDelta0.bex 2
        (pureDelta0_watches 0 1))).and (PureDelta0.bex 2 ((PureDelta0.ball 1
          (pureDelta0_levLe 0 1)).and (pureDelta0_spread 4 1 2 0))))
  exact (h.toDefinable2 (M := V) [aleph1In V, fins V] (by
    simp [aleph1In_mem, fins_mem])).of_iff fun _ _ ↦ Iff.rfl

/-- The set of conditions is in the model. -/
theorem conds_mem : conds V ∈ V :=
  pairSep_mem definable2_good (ctbl_mem nodes_mem) (ctbl_mem proms_mem)

/-- The defining property of the conditions. -/
theorem pair_mem_conds : ZFSet.pair a F ∈ conds V ↔ (a ∈ V ∧ a ⊆ nodes V ∧ IsCountableIn V a) ∧
    (F ∈ V ∧ F ⊆ proms V ∧ IsCountableIn V F) ∧ Good V a F := by
  rw [conds, pair_mem_sep, mem_ctbl nodes_mem, mem_ctbl proms_mem]

/-- A condition is a pair. -/
theorem exists_of_mem_conds (hp : p ∈ conds V) : ∃ a F, p = ZFSet.pair a F := by
  obtain ⟨a, -, F, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
  exact ⟨a, F, rfl⟩

/-- The order of conditions, on pairs. -/
@[simp] theorem condLe_pair : CondLe (ZFSet.pair a F) (ZFSet.pair b G) ↔ b ⊆ a ∧ G ⊆ F := by
  constructor
  · rintro ⟨_, _, h, _, _, h', h₁, h₂⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact ⟨h₁, h₂⟩
  · exact fun h ↦ ⟨_, _, rfl, _, _, rfl, h⟩

/-- The order of conditions is transitive. -/
theorem CondLe.trans (h : CondLe p q) (h' : CondLe q r) : CondLe p r := by
  obtain ⟨a, F, rfl, b, G, rfl, h₁, h₂⟩ := h
  obtain ⟨_, _, h, c, H, rfl, h₃, h₄⟩ := h'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact condLe_pair.mpr ⟨fun _ h ↦ h₁ (h₃ h), fun _ h ↦ h₂ (h₄ h)⟩

/-- The empty set is countable in the model. -/
theorem empty_countable : IsCountableIn V (∅ : ZFSet.{u}) :=
  isCountableIn_of_subset (empty_mem V) omega_mem (ZFSet.empty_subset _) isCountableIn_omega

/-- The pair of empty sets is a condition. -/
theorem one_mem_conds : ZFSet.pair ∅ ∅ ∈ conds V :=
  pair_mem_conds.mpr ⟨⟨empty_mem V, ZFSet.empty_subset _, empty_countable⟩,
    ⟨empty_mem V, ZFSet.empty_subset _, empty_countable⟩,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    ZFSet.omega, omega_mem_aleph1In, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

variable (V) in
/-- The poset which adds an uncountable antichain to every Souslin tree. -/
def treePoset : ForcingPoset V where
  P := conds V
  le := ZFSet.pairSep CondLe (conds V) (conds V)
  one := ZFSet.pair ∅ ∅
  P_mem := conds_mem
  le_mem := pairSep_mem ((pureDelta0_condLe 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    conds_mem conds_mem
  one_mem := trans conds_mem one_mem_conds
  one_mem_P := one_mem_conds
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ by
    obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hp
    exact pair_mem_sep.mpr ⟨hp, hp, condLe_pair.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, -, h₁⟩ := pair_mem_sep.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_sep.mp h'
    exact pair_mem_sep.mpr ⟨hp, hr, h₁.trans h₂⟩
  le_one := fun p hp ↦ by
    obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hp
    exact pair_mem_sep.mpr ⟨hp, one_mem_conds,
      condLe_pair.mpr ⟨ZFSet.empty_subset _, ZFSet.empty_subset _⟩⟩

/-- The order of the poset is `CondLe` between conditions. -/
theorem le_iff : (treePoset V).Le p q ↔ p ∈ conds V ∧ q ∈ conds V ∧ CondLe p q := pair_mem_sep

/-! ### Extending conditions -/

/-- The members of a promise at `β` consist of nodes of level `β`. -/
theorem isPromise_level (hZ : Z ∈ proms V) (hz : ZFSet.pair β s ∈ Z) (hc : c ∈ s) : Lev c β := by
  obtain ⟨-, hs, h⟩ := mem_proms.mp hZ
  obtain ⟨hβ, hf⟩ := ZFSet.pair_mem_prod.mp (hs hz)
  exact (h β hβ s hf hz).1 c hc

/-- The empty set is a finite set of nodes. -/
theorem empty_mem_fins : ∅ ∈ fins V := empty_mem_finSubsetsIn nodes_mem

/-- A node below one of no larger height is equal to it. -/
theorem NodeLe.eq (h : NodeLe c d) (hd : d ∈ nodes V) (hl : Lev c γ) (hle : LevLe d γ) :
    c = d := by
  obtain ⟨T, x, rfl, _, y, rfl, rfl, hs⟩ := h
  have hf := tree_isFunction (mem_trees.mp (pair_mem_nodes.mp hd).1).2 (pair_mem_nodes.mp hd).2
  have h' := subset_of_dom hf (fun _ h ↦ h) hs ((lev_pair.mp hl).symm ▸ levLe_pair.mp hle)
  exact congrArg _ (ZFSet.ext fun _ ↦ ⟨fun h ↦ hs h, fun h ↦ h' h⟩)

/-- Refining a free set of nodes keeps it free, if it lies above the antichain. -/
theorem Free.above (h : Free s a) (ha : ∀ e ∈ a, LevLe e α) (hs : ∀ c ∈ s, Lev c α)
    (ht : t ⊆ nodes V) (hts : Above t s) : Free t a := fun d hd e he hed ↦ by
  obtain ⟨c, hc, hcd⟩ := hts d hd
  exact h c hc e he (nodeLe_of_level (funs_of_nodes ht) hd hed hcd (ha e he) (hs c hc))

/-- The spreading condition passes to larger heights. -/
theorem Spread.raise (h : Spread V a F α) (hF : F ⊆ proms V) (hα : α ∈ aleph1In V)
    (ha : ∀ e ∈ a, LevLe e α) (hβ : β ∈ aleph1In V) (hs : α ⊆ β) : Spread V a F β := by
  intro Z hZ E hE
  obtain ⟨hEn, hEf⟩ := mem_fins.mp hE
  obtain ⟨s, hsf, hsZ, hsE, hsa⟩ := h Z hZ _ (cut_mem_fins (γ := α) (funs_of_nodes hEn) hEf)
  obtain ⟨t, ht, htZ, hts⟩ := ((mem_proms.mp (hF hZ)).2.2 α hα s hsf hsZ).2 β hβ hs
  have hl (c) (hc : c ∈ s) := isPromise_level (hF hZ) hsZ hc
  refine ⟨t, ht, htZ, fun d hd hdE ↦ ?_, hsa.above ha hl (mem_fins.mp ht).1 hts⟩
  obtain ⟨c, hc, hcd⟩ := hts d hd
  exact hsE c hc (mem_cut.mpr ⟨(mem_fins.mp hsf).1 hc, hl c hc, d, hdE, hcd⟩)

/-- A common bound for two countable ordinals. -/
theorem exists_max (hα : α ∈ aleph1In V) (hβ : β ∈ aleph1In V) :
    ∃ γ ∈ aleph1In V, α ⊆ γ ∧ β ⊆ γ :=
  ⟨α ∪ β, union_mem_of_isOrdinal isOrdinal_aleph1In hα hβ, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩

/-- Adding one element preserves countability in the model. -/
theorem insert_countable (hx : x ∈ V) (ha : a ∈ V) (hc : IsCountableIn V a) :
    IsCountableIn V (insert x a) := isCountableIn_insert hx ha hc

/-- A nonempty promise all of whose high members are free can be added to a condition. -/
theorem insert_promise (hp : ZFSet.pair a F ∈ conds V) (hZ : Z ∈ proms V) (hne : ∃ z, z ∈ Z)
    (hα : α ∈ aleph1In V) (hf : ∀ β ∈ aleph1In V, α ⊆ β → ∀ s ∈ fins V, ZFSet.pair β s ∈ Z →
      Free s a) : ZFSet.pair a (insert Z F) ∈ conds V := by
  obtain ⟨ha, ⟨hFV, hFp, hFc⟩, h₁, h₂, α₁, hα₁, hl, hs⟩ := pair_mem_conds.mp hp
  obtain ⟨hZV, hZs, hZp⟩ := mem_proms.mp hZ
  obtain ⟨α₂, hα₂, hsp⟩ := exists_spread hZV hZs hZp hne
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
  · exact hs.raise hFp hα₁ hl hγ (fun _ h ↦ hβγ (h13 h)) Y hY
  have hsp' : Spread V ∅ {Y} α₂ := fun W hW E hE ↦ by
    obtain rfl := ZFSet.mem_singleton.mp hW
    obtain ⟨s, hs, h, h'⟩ := hsp E hE
    exact ⟨s, hs, h, h', fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  intro E hE
  obtain ⟨s, hs, hsY, hsE, -⟩ := hsp'.raise (fun W hW ↦ ZFSet.mem_singleton.mp hW ▸ hZ) hα₂
    (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) hγ (fun _ h ↦ hβγ (h23 h)) Y
    (ZFSet.mem_singleton.mpr rfl) E hE
  exact ⟨s, hs, hsY, hsE, hf γ hγ hαγ s hs hsY⟩

/-- The promise consisting of all nodes of a tree. -/
def single (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun β s ↦ ∃ x ∈ T, dom x = β ∧ ∃ c ∈ s, c = ZFSet.pair T x ∧ ∀ d ∈ s, d = c)
    (aleph1In V) (fins V)

/-- The defining property of `single`. -/
theorem mem_single (hT : T ∈ trees V) : ZFSet.pair β s ∈ single V T ↔
    ∃ x ∈ T, dom x = β ∧ s = {ZFSet.pair T x} := by
  rw [single, pair_mem_sep]
  constructor
  · rintro ⟨-, -, x, hx, hd, c, hc, rfl, h⟩
    refine ⟨x, hx, hd, ZFSet.ext fun d ↦ ?_⟩
    rw [ZFSet.mem_singleton]
    exact ⟨h d, fun h ↦ h ▸ hc⟩
  · rintro ⟨x, hx, rfl, rfl⟩
    refine ⟨(mem_trees.mp hT).2.isOrdinal_dom hx, mem_fins.mpr ⟨fun d hd ↦ ?_, ?_⟩, x, hx, rfl, _,
      ZFSet.mem_singleton.mpr rfl, rfl, fun d hd ↦ ZFSet.mem_singleton.mp hd⟩
    · exact ZFSet.mem_singleton.mp hd ▸ pair_mem_nodes.mpr ⟨hT, hx⟩
    · exact (Set.finite_singleton (ZFSet.pair T x)).subset fun d hd ↦ ZFSet.mem_singleton.mp hd

/-- `single V T` is a promise. -/
theorem single_mem (hT : T ∈ trees V) : single V T ∈ proms V := by
  obtain ⟨hTV, hS⟩ := mem_trees.mp hT
  refine mem_proms.mpr ⟨pairSep_mem ?_ aleph1In_mem fins_mem, fun z hz ↦ ?_, ?_⟩
  · have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ x ∈ ρ 2, dom x = ρ 0 ∧ ∃ c ∈ ρ 1,
        c = ZFSet.pair (ρ 2) x ∧ ∀ d ∈ ρ 1, d = c) :=
      .bex 2 ((pureDelta0_dom_eq 0 1).and (.bex 2 ((PureDelta0.isPair 4 1 0).and
        (.ball 3 (PureDelta0.eq 0 1)))))
    exact (h.toDefinable2 (M := V) [T] (by simpa using hTV)).of_iff fun _ _ ↦ Iff.rfl
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · intro β hβ s hs hz
    obtain ⟨x, hx, rfl, rfl⟩ := (mem_single hT).mp hz
    refine ⟨fun c hc ↦ ZFSet.mem_singleton.mp hc ▸ lev_pair.mpr rfl, fun γ hγ hxγ ↦ ?_⟩
    obtain ⟨y, hy, hd, hxy⟩ := hS.2.2.2.2.1 x hx γ hγ hxγ
    have hm := (mem_single hT).mpr ⟨y, hy, hd, rfl⟩
    exact ⟨_, (pair_mem_sep.mp hm).2.1, hm, fun d hd ↦ ⟨_, ZFSet.mem_singleton.mpr rfl,
      ZFSet.mem_singleton.mp hd ▸ nodeLe_pair.mpr ⟨rfl, hxy⟩⟩⟩

/-- Every condition can be extended so as to watch a given tree. -/
theorem exists_watch (hp : ZFSet.pair a F ∈ conds V) (hT : T ∈ trees V) :
    ∃ G, F ⊆ G ∧ ZFSet.pair a G ∈ conds V ∧ ∃ Z ∈ G, ∀ x, Watches Z (ZFSet.pair T x) := by
  have hw {Z x y} (h : Watches Z (ZFSet.pair T x)) : Watches Z (ZFSet.pair T y) := fun z hz ↦ by
    obtain ⟨β, s, he, d, hd, _, _, h', S, w, rfl, rfl⟩ := h z hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact ⟨β, s, he, _, hd, sameTree_pair.mpr rfl⟩
  by_cases h : ∃ x, ZFSet.pair T x ∈ a
  · obtain ⟨x, hx⟩ := h
    obtain ⟨Z, hZ, hZx⟩ := (pair_mem_conds.mp hp).2.2.2.1 _ hx
    exact ⟨F, fun _ h ↦ h, hp, Z, hZ, fun y ↦ hw hZx⟩
  push Not at h
  have hS := (mem_trees.mp hT).2
  obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty T).resolve_left hS.2.1
  refine ⟨insert (single V T) F, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
    insert_promise hp (single_mem hT) ⟨_, (mem_single hT).mpr ⟨x, hx, rfl, rfl⟩⟩
      omega_mem_aleph1In fun β _ _ s _ hs c hc e he hec ↦ ?_, _, ZFSet.mem_insert _ _,
      fun y z hz ↦ ?_⟩
  · obtain ⟨y, hy, -, rfl⟩ := (mem_single hT).mp hs
    obtain rfl := ZFSet.mem_singleton.mp hc
    obtain ⟨S, w, rfl, _, _, h', rfl, -⟩ := hec
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact h w he
  · obtain ⟨β, -, s, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨w, hw, -, rfl⟩ := (mem_single hT).mp hz
    exact ⟨β, _, rfl, _, ZFSet.mem_singleton.mpr rfl, sameTree_pair.mpr rfl⟩

/-- Every condition can be extended by a node of a given tree above a given height. -/
theorem exists_node (hp : p ∈ conds V) (hT : T ∈ trees V) (hβ : β ∈ aleph1In V) :
    ∃ q, (treePoset V).Le q p ∧ ∃ a F x, q = ZFSet.pair a F ∧ ZFSet.pair T x ∈ a ∧
      β ⊆ dom x := by
  obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hp
  obtain ⟨G, hFG, hq, Z, hZ, hw⟩ := exists_watch hp hT
  obtain ⟨⟨haV, han, hac⟩, hG, h₁, h₂, α₁, hα₁, hl, hs⟩ := pair_mem_conds.mp hq
  obtain ⟨α, hα, h1α, hβα⟩ := exists_max hα₁ hβ
  have hl' (c) (hc : c ∈ a) : LevLe c α := (hl c hc).mono h1α
  have hs' := hs.raise hG.2.1 hα₁ hl hα h1α
  obtain ⟨s, hsf, hsZ, -, hsa⟩ := hs' Z hZ ∅ empty_mem_fins
  obtain ⟨_, _, he, d, hd, hTd⟩ := hw ∅ _ hsZ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨_, _, h', S, x, rfl, rfl⟩ := hTd
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  have hdn := (mem_fins.mp hsf).1 hd
  have hdl := isPromise_level (hG.2.1 hZ) hsZ hd
  have hdV := trans nodes_mem hdn
  set d := ZFSet.pair T x with hdd
  have hr : ZFSet.pair (insert d a) G ∈ conds V := by
    refine pair_mem_conds.mpr ⟨⟨insert_mem hdV haV, fun c hc ↦ ?_, insert_countable hdV haV hac⟩,
      hG, fun c hc e he hce ↦ ?_, fun c hc ↦ ?_, α, hα, fun c hc ↦ ?_, fun Y hY E hE ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
      exacts [hdn, han hc]
    · rcases ZFSet.mem_insert_iff.mp hc with rfl | hc <;>
        rcases ZFSet.mem_insert_iff.mp he with rfl | he
      · rfl
      · exact hce.eq (han he) hdl (hl' e he)
      · exact (hsa _ hd c hc hce).elim
      · exact h₁ c hc e he hce
    · rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
      exacts [⟨Z, hZ, hw x⟩, h₂ c hc]
    · rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
      exacts [hdl.le, hl' c hc]
    · obtain ⟨hEn, hEf⟩ := mem_fins.mp hE
      obtain ⟨t, ht, htY, htE, hta⟩ := hs' Y hY (insert d E) (mem_fins.mpr ⟨fun c hc ↦ by
        rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
        exacts [hdn, hEn hc], finite_insert hEf⟩)
      refine ⟨t, ht, htY, fun c hc hcE ↦ htE c hc (ZFSet.mem_insert_of_mem _ hcE),
        fun c hc e he hec ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp he with rfl | he
      · have hcd := hec.eq ((mem_fins.mp ht).1 hc) hdl (isPromise_level (hG.2.1 hY) htY hc).le
        exact htE c hc (hcd ▸ ZFSet.mem_insert _ _)
      · exact hta c hc e he hec
  exact ⟨_, le_iff.mpr ⟨hr, hp, condLe_pair.mpr ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, hFG⟩⟩,
    _, _, x, rfl, ZFSet.mem_insert _ _, fun _ h ↦ (lev_pair.mp hdl).symm ▸ hβα h⟩

end TopologyByExample.Forcing.TreePoset
