/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Promise

/-!
# A poset adding a free sequence for a relation of being far

A condition consists of a countable set `s` of ultrafilters, a countable ordinal `β` and a countable
set of promises, such that some set belonging to all members of `s` is far from a set which almost
contains the set with number `β` of the decreasing sequence. A stronger condition may add
ultrafilters which contain the set with number `β`, may raise `β`, and may add promises. For every
promise `f` of the weaker condition, the pairs `(α, W)` in `f` such that `W` belongs to all new
ultrafilters have to form a promise of the stronger condition.

We also store the parameters in each condition, so that a map which fixes the set of conditions
fixes the parameters.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k B : ZFSet.{u}}
variable {a b c d f g p q r s t x y z W α β γ ξ P Q Φ Ψ : ZFSet.{u}}

/-! ### Components of pairs -/

/-- The first component of a pair. -/
def fst (z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sep (fun a ↦ ∃ b, z = ZFSet.pair a b) (ZFSet.sUnion z))

/-- The second component of a pair. -/
def snd (z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sep (fun b ↦ ∃ a, z = ZFSet.pair a b) (ZFSet.sUnion z))

theorem mem_sUnion_pair : c ∈ ZFSet.sUnion (ZFSet.pair a b) ↔ c = a ∨ c = b := by
  rw [ZFSet.pair, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨x, hx, hc⟩
    rcases ZFSet.mem_pair.mp hx with rfl | rfl
    exacts [.inl (ZFSet.mem_singleton.mp hc), ZFSet.mem_pair.mp hc]
  · exact fun h ↦ ⟨{a, b}, ZFSet.mem_pair.mpr (.inr rfl), ZFSet.mem_pair.mpr h⟩

theorem mem_fst : x ∈ fst z ↔ ∃ a b, z = ZFSet.pair a b ∧ x ∈ a := by
  rw [fst, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨a, ha, hx⟩
    obtain ⟨-, b, rfl⟩ := ZFSet.mem_sep.mp ha
    exact ⟨a, b, rfl, hx⟩
  · rintro ⟨a, b, rfl, hx⟩
    exact ⟨a, ZFSet.mem_sep.mpr ⟨mem_sUnion_pair.mpr (.inl rfl), b, rfl⟩, hx⟩

theorem mem_snd : x ∈ snd z ↔ ∃ a b, z = ZFSet.pair a b ∧ x ∈ b := by
  rw [snd, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨b, hb, hx⟩
    obtain ⟨-, a, rfl⟩ := ZFSet.mem_sep.mp hb
    exact ⟨a, b, rfl, hx⟩
  · rintro ⟨a, b, rfl, hx⟩
    exact ⟨b, ZFSet.mem_sep.mpr ⟨mem_sUnion_pair.mpr (.inr rfl), a, rfl⟩, hx⟩

@[simp] theorem fst_pair : fst (ZFSet.pair a b) = a := by
  ext x
  rw [mem_fst]
  constructor
  · rintro ⟨a', b', h, hx⟩
    exact (ZFSet.pair_inj.mp h).1 ▸ hx
  · exact fun h ↦ ⟨a, b, rfl, h⟩

@[simp] theorem snd_pair : snd (ZFSet.pair a b) = b := by
  ext x
  rw [mem_snd]
  constructor
  · rintro ⟨a', b', h, hx⟩
    exact (ZFSet.pair_inj.mp h).2 ▸ hx
  · exact fun h ↦ ⟨a, b, rfl, h⟩

theorem comps_mem (hz : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V := by
  have h : ({a, b} : ZFSet.{u}) ∈ V :=
    trans hz (show _ ∈ ZFSet.pair a b from ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨trans h (ZFSet.mem_pair.mpr (.inl rfl)), trans h (ZFSet.mem_pair.mpr (.inr rfl))⟩

theorem definable_fst : Definable2 V fun y z : ZFSet.{u} ↦ y = fst z := by
  have h : Definable2 V fun y z : ZFSet.{u} ↦
      (∀ x ∈ y, ∃ a ∈ V, ∃ b ∈ V, z = ZFSet.pair a b ∧ x ∈ a) ∧
        ∀ a ∈ V, ∀ b ∈ V, z = ZFSet.pair a b → a ⊆ y := by zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun x ↦ ?_, fun he ↦ ?_⟩
  · rw [mem_fst]
    refine ⟨fun hx ↦ ?_, fun ⟨a, b, h, hx⟩ ↦ ?_⟩
    · obtain ⟨a, -, b, -, h⟩ := h1 x hx
      exact ⟨a, b, h⟩
    · obtain ⟨ha, hb⟩ := comps_mem (V := V) (h ▸ hρ 1)
      exact h2 a ha b hb h hx
  · change ρ 0 = fst (ρ 1) at he
    refine ⟨fun x hx ↦ ?_, fun a _ b _ h x hx ↦ he ▸ mem_fst.mpr ⟨a, b, h, hx⟩⟩
    obtain ⟨a, b, h, hx⟩ := mem_fst.mp (he ▸ hx)
    obtain ⟨ha, hb⟩ := comps_mem (V := V) (h ▸ hρ 1)
    exact ⟨a, ha, b, hb, h, hx⟩

theorem definable_snd : Definable2 V fun y z : ZFSet.{u} ↦ y = snd z := by
  have h : Definable2 V fun y z : ZFSet.{u} ↦
      (∀ x ∈ y, ∃ a ∈ V, ∃ b ∈ V, z = ZFSet.pair a b ∧ x ∈ b) ∧
        ∀ a ∈ V, ∀ b ∈ V, z = ZFSet.pair a b → b ⊆ y := by zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun x ↦ ?_, fun he ↦ ?_⟩
  · rw [mem_snd]
    refine ⟨fun hx ↦ ?_, fun ⟨a, b, h, hx⟩ ↦ ?_⟩
    · obtain ⟨a, -, b, -, h⟩ := h1 x hx
      exact ⟨a, b, h⟩
    · obtain ⟨ha, hb⟩ := comps_mem (V := V) (h ▸ hρ 1)
      exact h2 a ha b hb h hx
  · change ρ 0 = snd (ρ 1) at he
    refine ⟨fun x hx ↦ ?_, fun a _ b _ h x hx ↦ he ▸ mem_snd.mpr ⟨a, b, h, hx⟩⟩
    obtain ⟨a, b, h, hx⟩ := mem_snd.mp (he ▸ hx)
    obtain ⟨ha, hb⟩ := comps_mem (V := V) (h ▸ hρ 1)
    exact ⟨a, ha, b, hb, h, hx⟩

theorem fst_mem (hz : z ∈ V) : fst z ∈ V := by
  by_cases h : ∃ a b, z = ZFSet.pair a b
  · obtain ⟨a, b, rfl⟩ := h
    exact fst_pair ▸ (comps_mem hz).1
  · have : fst z = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦
      let ⟨a, b, h', _⟩ := mem_fst.mp hx
      h ⟨a, b, h'⟩
    exact this ▸ empty_mem V

theorem snd_mem (hz : z ∈ V) : snd z ∈ V := by
  by_cases h : ∃ a b, z = ZFSet.pair a b
  · obtain ⟨a, b, rfl⟩ := h
    exact snd_pair ▸ (comps_mem hz).2
  · have : snd z = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦
      let ⟨a, b, h', _⟩ := mem_snd.mp hx
      h ⟨a, b, h'⟩
    exact this ▸ empty_mem V

/-! ### Restricting promises -/

/-- The pairs `(α, W)` in `f` such that `W` belongs to all ultrafilters in `s` but not in `t`. -/
def restr (k f s t : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∀ ξ ∈ s, ξ ∉ t → In k ξ (snd z)) f

theorem pair_mem_restr : ZFSet.pair α W ∈ restr k f s t ↔
    ZFSet.pair α W ∈ f ∧ ∀ ξ ∈ s, ξ ∉ t → In k ξ W := by
  rw [restr, ZFSet.mem_sep, snd_pair]

theorem restr_self : restr k f s s = f := by
  ext z
  rw [restr, ZFSet.mem_sep, and_iff_left fun ξ h h' ↦ (h' h).elim]

theorem restr_restr (hts : t ⊆ s) (hsr : s ⊆ r) :
    restr k (restr k f s t) r s = restr k f r t := by
  ext z
  simp only [restr, ZFSet.mem_sep, and_assoc]
  refine and_congr_right fun _ ↦ ⟨fun ⟨h1, h2⟩ ξ hξ ht ↦ ?_, fun h ↦
    ⟨fun ξ hξ ht ↦ h ξ (hsr hξ) ht, fun ξ hξ hs ↦ h ξ hξ fun ht ↦ hs (hts ht)⟩⟩
  by_cases hs : ξ ∈ s
  exacts [h1 ξ hs ht, h2 ξ hξ hs]

/-- It is definable that a set is a restriction of a given one. -/
theorem definable_restr (hk : k ∈ V) {t₁ t₂ t₃ t₄ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : DefTerm V t₁) (h₂ : DefTerm V t₂) (h₃ : DefTerm V t₃) (h₄ : DefTerm V t₄) :
    DefinablePred V fun ρ ↦ t₁ ρ = restr k (t₂ ρ) (t₃ ρ) (t₄ ρ) := by
  have h : DefinablePred V fun ρ ↦ (∀ z ∈ t₁ ρ, z ∈ t₂ ρ ∧
      ∀ ξ ∈ t₃ ρ, ξ ∉ t₄ ρ → ZFSet.pair ξ (snd z) ∈ k) ∧
      ∀ z ∈ t₂ ρ, (∀ ξ ∈ t₃ ρ, ξ ∉ t₄ ρ → ZFSet.pair ξ (snd z) ∈ k) → z ∈ t₁ ρ := by
    have h₂' := h₂.shift
    have h₃' := h₃.shift
    have h₁' := h₁.shift
    have h₄' := h₄.shift.shift
    have hs : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ snd (ρ 1) :=
      .app1 definable_snd (fun _ ↦ snd_mem) (.var 1)
    have hin : DefinablePred V fun ρ : ℕ → ZFSet.{u} ↦ ∀ ξ ∈ t₃ fun n ↦ ρ (n + 1),
        ξ ∉ t₄ (fun n ↦ ρ (n + 1)) → ZFSet.pair ξ (snd (ρ 0)) ∈ k :=
      .ball' h₃' (.imp (.not (.mem' (.var 0) h₄')) (.mem' (.pair (.var 0) hs) (.const hk)))
    exact .and (.ball' h₁ (.and (.mem' (.var 0) h₂') hin))
      (.ball' h₂ (.imp hin (.mem' (.var 0) h₁')))
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun z ↦ ?_, fun he ↦ ?_⟩
  · exact ⟨fun hz ↦ ZFSet.mem_sep.mpr (h1 z hz), fun hz ↦
      h2 z (ZFSet.mem_sep.mp hz).1 (ZFSet.mem_sep.mp hz).2⟩
  · exact ⟨fun z hz ↦ ZFSet.mem_sep.mp (he ▸ hz), fun z hz h ↦ he ▸ ZFSet.mem_sep.mpr ⟨hz, h⟩⟩

theorem restr_mem (hk : k ∈ V) (hf : f ∈ V) (hs : s ∈ V) (ht : t ∈ V) : restr k f s t ∈ V := by
  refine sep_mem_of_definable ?_ hf
  unfold In
  zfdef [definable_snd]
  exact fun _ ↦ snd_mem

theorem restr_subset : restr k f s t ⊆ f := ZFSet.sep_subset

/-! ### Conditions -/

/-- The set of promises. -/
def proms (V : Set ZFSet.{u}) [TransitiveModel V] (R k B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsPromise V R k B) (powersetIn V (ZFSet.prod (aleph1In V) (reals V)))

/-- The possible first components of a condition. -/
abbrev supps (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} := ctbl V (aleph1In V)

/-- The possible pairs of the second and the third component of a condition. -/
abbrev rests (V : Set ZFSet.{u}) [TransitiveModel V] (R k B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (aleph1In V) (ctbl V (proms V R k B))

/-- The parameters of the poset. Under the continuum hypothesis they are hereditarily of size at
most `ℵ₁`, unlike the set of promises. -/
def pars (V : Set ZFSet.{u}) [TransitiveModel V] (R k B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair R k) (ZFSet.pair B (reals V))

/-- The condition with the given components. -/
def cond (V : Set ZFSet.{u}) [TransitiveModel V] (R k B s β Φ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair s (ZFSet.pair β Φ)) (pars V R k B)

/-- The set of ultrafilters of a condition. -/
def sup (p : ZFSet.{u}) : ZFSet.{u} := fst (fst p)

/-- The ordinal of a condition. -/
def ht (p : ZFSet.{u}) : ZFSet.{u} := fst (snd (fst p))

/-- The set of promises of a condition. -/
def pro (p : ZFSet.{u}) : ZFSet.{u} := snd (snd (fst p))

@[simp] theorem sup_mk : sup (cond V R k B s β Φ) = s := by simp [sup, cond]
@[simp] theorem ht_mk : ht (cond V R k B s β Φ) = β := by simp [ht, cond]
@[simp] theorem pro_mk : pro (cond V R k B s β Φ) = Φ := by simp [pro, cond]

/-- Some set belonging to all members of `s` is far from a set which almost contains the set with
number `β` of the sequence. -/
def Apart (V : Set ZFSet.{u}) [TransitiveModel V] (R k B s β : ZFSet.{u}) : Prop :=
  ∃ W ∈ reals V, ∃ b ∈ reals V, Far R W b ∧ (∀ ξ ∈ s, In k ξ W) ∧ AlmostSubset (apply B β) b

/-- The set of conditions. -/
def conds (V : Set ZFSet.{u}) [TransitiveModel V] (R k B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ Apart V R k B (sup p) (ht p))
    (ZFSet.prod (ZFSet.prod (supps V) (rests V R k B)) {pars V R k B})

/-- The order of the conditions. -/
def CondLe (k B q p : ZFSet.{u}) : Prop :=
  sup p ⊆ sup q ∧ ht p ⊆ ht q ∧ (∀ ξ ∈ sup q, ξ ∉ sup p → In k ξ (apply B (ht p))) ∧
    ∀ f ∈ pro p, restr k f (sup q) (sup p) ∈ pro q

theorem mk_mem : cond V R k B s β Φ ∈ conds V R k B ↔ s ∈ supps V ∧ β ∈ aleph1In V ∧
    Φ ∈ ctbl V (proms V R k B) ∧ Apart V R k B s β := by
  rw [conds, ZFSet.mem_sep, sup_mk, ht_mk, cond, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod,
    ZFSet.pair_mem_prod, ZFSet.mem_singleton]
  tauto

theorem eq_mk (hp : p ∈ conds V R k B) : p = cond V R k B (sup p) (ht p) (pro p) := by
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
  obtain ⟨s, -, z, hz, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨β, -, Φ, -, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain rfl := ZFSet.mem_singleton.mp hy
  change cond V R k B s β Φ = cond V R k B (sup (cond V R k B s β Φ)) (ht (cond V R k B s β Φ))
    (pro (cond V R k B s β Φ))
  rw [sup_mk, ht_mk, pro_mk]

theorem mem_conds (hp : p ∈ conds V R k B) : sup p ∈ supps V ∧ ht p ∈ aleph1In V ∧
    pro p ∈ ctbl V (proms V R k B) ∧ Apart V R k B (sup p) (ht p) := by
  rw [eq_mk hp, mk_mem] at hp
  exact hp

theorem CondLe.refl : CondLe k B p p :=
  ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h h' ↦ (h' h).elim, fun _ hf ↦ restr_self.symm ▸ hf⟩

theorem prod_mem' : ZFSet.prod (aleph1In V) (reals V) ∈ V := prod_mem aleph1In_mem reals_mem

theorem mem_proms : f ∈ proms V R k B ↔ f ∈ V ∧ f ⊆ ZFSet.prod (aleph1In V) (reals V) ∧
    IsPromise V R k B f := by
  rw [proms, ZFSet.mem_sep, mem_powersetIn prod_mem', and_assoc]

theorem supps_mem : supps V ∈ V := ctbl_mem aleph1In_mem

theorem sup_mem (hp : p ∈ V) : sup p ∈ V := fst_mem (fst_mem hp)

theorem ht_mem (hp : p ∈ V) : ht p ∈ V := fst_mem (snd_mem (fst_mem hp))

theorem pro_mem (hp : p ∈ V) : pro p ∈ V := snd_mem (snd_mem (fst_mem hp))

theorem definable_sup : Definable2 V fun y p : ZFSet.{u} ↦ y = sup p := by
  unfold sup
  zfdef [definable_fst]
  exact fun _ ↦ fst_mem

theorem definable_ht : Definable2 V fun y p : ZFSet.{u} ↦ y = ht p := by
  unfold ht
  zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

theorem definable_pro : Definable2 V fun y p : ZFSet.{u} ↦ y = pro p := by
  unfold pro
  zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

variable {t₁ t₂ : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem defTerm_fst (h : DefTerm V t₁) : DefTerm V fun ρ ↦ fst (t₁ ρ) :=
  .app1 definable_fst (fun _ ↦ fst_mem) h

theorem defTerm_snd (h : DefTerm V t₁) : DefTerm V fun ρ ↦ snd (t₁ ρ) :=
  .app1 definable_snd (fun _ ↦ snd_mem) h

theorem defTerm_sup (h : DefTerm V t₁) : DefTerm V fun ρ ↦ sup (t₁ ρ) :=
  .app1 definable_sup (fun _ ↦ sup_mem) h

theorem defTerm_ht (h : DefTerm V t₁) : DefTerm V fun ρ ↦ ht (t₁ ρ) :=
  .app1 definable_ht (fun _ ↦ ht_mem) h

theorem defTerm_pro (h : DefTerm V t₁) : DefTerm V fun ρ ↦ pro (t₁ ρ) :=
  .app1 definable_pro (fun _ ↦ pro_mem) h

namespace Setting

variable (S : Setting V R k B)

include S

theorem proms_mem : proms V R k B ∈ V :=
  sep_mem_of_definable S.definable_isPromise (powersetIn_mem prod_mem')

theorem rests_mem : rests V R k B ∈ V := prod_mem aleph1In_mem (ctbl_mem S.proms_mem)

theorem pars_mem : pars V R k B ∈ V :=
  pair_mem (pair_mem S.rel_mem S.filt_mem) (pair_mem S.seq_mem reals_mem)

theorem conds_mem : conds V R k B ∈ V := by
  have hP := reals_mem (V := V)
  have h1 := S.rel_mem
  have h2 := S.filt_mem
  have h3 := S.seq_mem
  refine sep_mem_of_definable ?_ (prod_mem (prod_mem supps_mem S.rests_mem)
    (singleton_mem S.pars_mem))
  unfold Apart Far In
  zfdef [definable_sup, definable_ht, definable_apply h3, definable2_almostSubset] <;>
    first | exact fun _ ↦ sup_mem | exact fun _ ↦ ht_mem | exact fun _ ↦ apply_mem h3

theorem definable_condLe : Definable2 V (CondLe k B) := by
  have h2 := S.filt_mem
  have h3 := S.seq_mem
  have h : Definable2 V fun q p : ZFSet.{u} ↦
      ((sup p ⊆ sup q ∧ ht p ⊆ ht q ∧ ∀ ξ ∈ sup q, ξ ∉ sup p →
        ZFSet.pair ξ (apply B (ht p)) ∈ k) ∧
      ∀ f ∈ pro p, ∃ g ∈ pro q, g = restr k f (sup q) (sup p)) := by
    refine .and ?_ (.ball' (defTerm_pro (.var 1)) (.bex' (defTerm_pro (.var 1))
      (definable_restr h2 (.var 0) (.var 1) (defTerm_sup (.var 2)) (defTerm_sup (.var 3)))))
    zfdef [definable_sup, definable_ht, definable_apply h3] <;>
      first | exact fun _ ↦ sup_mem | exact fun _ ↦ ht_mem | exact fun _ ↦ apply_mem h3
  refine h.of_iff fun ρ _ ↦ ?_
  simp only [exists_eq_right, and_assoc]
  exact Iff.rfl

theorem condLe_trans (hp : p ∈ conds V R k B) (hq : q ∈ conds V R k B) (h : CondLe k B r q)
    (h' : CondLe k B q p) : CondLe k B r p := by
  refine ⟨fun _ hx ↦ h.1 (h'.1 hx), fun _ hx ↦ h.2.1 (h'.2.1 hx), fun ξ hξ hp' ↦ ?_,
    fun f hf ↦ restr_restr h'.1 h.1 ▸ h.2.2.2 _ (h'.2.2.2 f hf)⟩
  by_cases hq' : ξ ∈ sup q
  · exact h'.2.2.1 ξ hq' hp'
  · exact S.up (h.2.2.1 ξ hξ hq') (S.seq_reals (mem_conds hp).2.1)
      (S.seq_le (mem_conds hq).2.1 h'.2.1 (mem_conds hp).2.1)

omit S in
theorem zero_mem : ∅ ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero

theorem condLe_one (hp : p ∈ conds V R k B) : CondLe k B p (cond V R k B ∅ ∅ ∅) := by
  refine ⟨?_, ?_, fun ξ hξ _ ↦ ?_, fun f hf ↦ ?_⟩
  · rw [sup_mk]
    exact ZFSet.empty_subset _
  · rw [ht_mk]
    exact ZFSet.empty_subset _
  · obtain ⟨hs, -, -, W, hW, b, hb, -, h, -⟩ := mem_conds hp
    rw [ht_mk, S.seq_zero]
    exact S.up (h ξ hξ) omega_reals (.of_subset (sub_omega hW))
  · rw [pro_mk] at hf
    exact (ZFSet.notMem_empty _ hf).elim

theorem one_mem : cond V R k B ∅ ∅ ∅ ∈ conds V R k B := by
  have h0 : ∅ ∈ reals V := mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  refine mk_mem.mpr ⟨(mem_ctbl aleph1In_mem).mpr ⟨empty_mem V, ZFSet.empty_subset _,
    empty_countable⟩, zero_mem, (mem_ctbl S.proms_mem).mpr ⟨empty_mem V, ZFSet.empty_subset _,
      empty_countable⟩, ∅, h0, _, omega_reals, S.far_empty,
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim, .of_subset ?_⟩
  rw [S.seq_zero]

/-- The poset which adds a free sequence for the relation. -/
def poset : ForcingPoset V where
  P := conds V R k B
  le := ZFSet.pairSep (CondLe k B) (conds V R k B) (conds V R k B)
  one := cond V R k B ∅ ∅ ∅
  P_mem := S.conds_mem
  le_mem := pairSep_mem S.definable_condLe S.conds_mem S.conds_mem
  one_mem := trans S.conds_mem S.one_mem
  one_mem_P := S.one_mem
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ pair_mem_sep.mpr ⟨hp, hp, .refl⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, hq, h₁⟩ := pair_mem_sep.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_sep.mp h'
    exact pair_mem_sep.mpr ⟨hp, hr, S.condLe_trans hr hq h₁ h₂⟩
  le_one := fun p hp ↦ pair_mem_sep.mpr ⟨hp, S.one_mem, S.condLe_one hp⟩

theorem le_iff : S.poset.Le q p ↔ q ∈ conds V R k B ∧ p ∈ conds V R k B ∧ CondLe k B q p :=
  pair_mem_sep

end Setting

end TopologyByExample.Forcing.FarRelationRows
