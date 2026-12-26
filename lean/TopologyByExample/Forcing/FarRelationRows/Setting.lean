/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.PPoint.Chain
public import TopologyByExample.Forcing.SequentialModels.FarRelationIn

/-!
# Relations of being far, ultrafilters and towers

Let `R` be a relation of being far between sets of natural numbers in a transitive model. We fix
`ω₁` nonprincipal ultrafilters such that each infinite set belongs to one of them, and a sequence of
length `ω₁` of infinite sets which decreases modulo finite sets. An ultrafilter is inside a set `W`
if one of its members is far from the complement of `W`. A set is good below `δ` if its complement
is far from some set which has infinite intersection with the first `δ` members of the sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel

/-- The sets of natural numbers of the model. -/
abbrev reals (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} := powersetIn V ZFSet.omega

/-- The complement of a set of natural numbers. -/
def co (A : ZFSet.{u}) : ZFSet.{u} := ZFSet.omega \ A

/-- The relation `R` holds for `A` and `B`. -/
def Far (R A B : ZFSet.{u}) : Prop := ZFSet.pair A B ∈ R

/-- The set `W` belongs to the ultrafilter with number `ξ`. -/
def In (k ξ W : ZFSet.{u}) : Prop := ZFSet.pair ξ W ∈ k

/-- The ultrafilter with number `ξ` is inside `W`: some member of it is far from the complement. -/
def Inside (V : Set ZFSet.{u}) [TransitiveModel V] (R k ξ W : ZFSet.{u}) : Prop :=
  ∃ F ∈ reals V, In k ξ F ∧ Far R (co W) F

/-- The set `K` meets the first `δ` members of the sequence `B` in infinite sets. -/
def Meets (B δ K : ZFSet.{u}) : Prop := ∀ α ∈ δ, IsInfiniteSubOmega (K ∩ apply B α)

/-- The set `O` is good below `δ`. -/
def Good (V : Set ZFSet.{u}) [TransitiveModel V] (R B δ O : ZFSet.{u}) : Prop :=
  ∃ K ∈ reals V, Far R (co O) K ∧ Meets B δ K

/-- The relation `R` of being far belongs to the model `V`. -/
structure FarRel (V : Set ZFSet.{u}) [TransitiveModel V] (R : ZFSet.{u}) : Prop where
  /-- The relation belongs to the model. -/
  rel_mem : R ∈ V
  /-- The relation is one of being far. -/
  far : IsFarOn ZFSet.omega (reals V) R

/-- The set `k` of pairs lists nonprincipal ultrafilters with numbers in `J`, such that each
infinite set of natural numbers belongs to one of them. -/
structure UltraList (V : Set ZFSet.{u}) [TransitiveModel V] (J k : ZFSet.{u}) : Prop where
  /-- The set of ultrafilters belongs to the model. -/
  filt_mem : k ∈ V
  /-- The ultrafilters consist of sets of natural numbers. -/
  filt_sub : k ⊆ ZFSet.prod J (reals V)
  /-- Members of the ultrafilters are infinite. -/
  infinite : ∀ {ξ W}, In k ξ W → IsInfiniteSubOmega W
  /-- The ultrafilters are closed under intersections. -/
  inter : ∀ {ξ W W'}, In k ξ W → In k ξ W' → In k ξ (W ∩ W')
  /-- The ultrafilters are closed under almost larger sets. -/
  up : ∀ {ξ W W'}, In k ξ W → W' ∈ reals V → AlmostSubset W W' → In k ξ W'
  /-- One of each set and its complement belongs to the ultrafilter. -/
  ultra : ∀ {ξ W}, ξ ∈ J → W ∈ reals V → In k ξ W ∨ In k ξ (co W)
  /-- Each infinite set belongs to one of the ultrafilters. -/
  exists_in : ∀ {W}, W ∈ reals V → IsInfiniteSubOmega W → ∃ ξ ∈ J, In k ξ W

/-- The relation `R`, the ultrafilters given by `k` and the decreasing sequence `B`. -/
structure Setting (V : Set ZFSet.{u}) [TransitiveModel V] (R k B : ZFSet.{u}) : Prop
    extends FarRel V R, UltraList V (aleph1In V) k where
  /-- The empty set is far from the set of all natural numbers. -/
  far_empty : Far R ∅ ZFSet.omega
  /-- The sequence belongs to the model. -/
  seq_mem : B ∈ V
  /-- The sequence is a function. -/
  seq_func : ZFSet.IsFunc (aleph1In V) (reals V) B
  /-- The first member of the sequence is the set of all natural numbers. -/
  seq_zero : apply B ∅ = ZFSet.omega
  /-- The members of the sequence are infinite. -/
  seq_infinite : ∀ {α}, α ∈ aleph1In V → IsInfiniteSubOmega (apply B α)
  /-- The sequence decreases. -/
  seq_anti : ∀ {α β}, β ∈ aleph1In V → α ∈ β → AlmostSubset (apply B β) (apply B α)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k B : ZFSet.{u}}
variable {b A A' C F K O W W' δ ξ α β : ZFSet.{u}}

/-! ### Sets of natural numbers -/

theorem reals_mem : reals V ∈ V := powersetIn_mem omega_mem

theorem mem_reals : A ∈ reals V ↔ A ∈ V ∧ A ⊆ ZFSet.omega := mem_powersetIn omega_mem

theorem sub_omega (h : A ∈ reals V) : A ⊆ ZFSet.omega := (mem_reals.mp h).2

theorem co_mem (h : A ∈ reals V) : co A ∈ reals V :=
  mem_reals.mpr ⟨sdiff_mem omega_mem (mem_reals.mp h).1, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩

theorem inter_reals (h : A ∈ reals V) (h' : A' ∈ reals V) : A ∩ A' ∈ reals V :=
  mem_reals.mpr ⟨inter_mem (mem_reals.mp h).1 (mem_reals.mp h').1,
    fun _ hx ↦ sub_omega h (ZFSet.mem_inter.mp hx).1⟩

theorem union_reals (h : A ∈ reals V) (h' : A' ∈ reals V) : A ∪ A' ∈ reals V :=
  mem_reals.mpr ⟨union_mem (mem_reals.mp h).1 (mem_reals.mp h').1,
    fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (sub_omega h ·) (sub_omega h' ·)⟩

theorem omega_reals : ZFSet.omega ∈ reals V := mem_reals.mpr ⟨omega_mem, fun _ h ↦ h⟩

theorem mem_co {n : ZFSet.{u}} : n ∈ co A ↔ n ∈ ZFSet.omega ∧ n ∉ A := ZFSet.mem_sdiff

theorem co_co (h : A ⊆ ZFSet.omega) : co (co A) = A := by
  ext n
  rw [mem_co, mem_co]
  exact ⟨fun h' ↦ by_contra fun hn ↦ h'.2 ⟨h'.1, hn⟩, fun h' ↦ ⟨h h', fun h'' ↦ h''.2 h'⟩⟩

theorem co_inter_subset : co (A ∩ A') ⊆ co A ∪ co A' := fun n hn ↦ by
  obtain ⟨h, h'⟩ := mem_co.mp hn
  by_cases hA : n ∈ A
  · exact ZFSet.mem_union.mpr (.inr (mem_co.mpr ⟨h, fun hA' ↦ h' (ZFSet.mem_inter.mpr ⟨hA, hA'⟩)⟩))
  · exact ZFSet.mem_union.mpr (.inl (mem_co.mpr ⟨h, hA⟩))

theorem inter_infinite_mono (h : IsInfiniteSubOmega (A ∩ C)) (hs : A ⊆ A')
    (ha : A' ⊆ ZFSet.omega) : IsInfiniteSubOmega (A' ∩ C) :=
  ⟨fun _ hx ↦ ha (ZFSet.mem_inter.mp hx).1, fun N hN ↦
    let ⟨n, hn, h⟩ := h.2 N hN
    ⟨n, ZFSet.mem_inter.mpr ⟨hs (ZFSet.mem_inter.mp hn).1, (ZFSet.mem_inter.mp hn).2⟩, h⟩⟩

/-- A common bound for two natural numbers. -/
theorem omega_max {m n : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    ∃ N ∈ ZFSet.omega, ∀ x ∈ ZFSet.omega, N ∈ x → m ∈ x ∧ n ∈ x := by
  have ht {x : ZFSet.{u}} (hx : x ∈ ZFSet.omega) := (isOrdinal_omega.mem hx).isTransitive
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hm)
    (isOrdinal_omega.mem hn) with h | rfl | h
  · exact ⟨n, hn, fun x hx hnx ↦ ⟨ht hx _ hnx h, hnx⟩⟩
  · exact ⟨m, hm, fun x _ h ↦ ⟨h, h⟩⟩
  · exact ⟨m, hm, fun x hx hmx ↦ ⟨hmx, ht hx _ hmx h⟩⟩

/-- If `A` is not almost contained in `W`, then `A \ W` is infinite. -/
theorem infinite_of_not_almostSubset (hA : A ⊆ ZFSet.omega) (h : ¬ AlmostSubset A W) :
    IsInfiniteSubOmega (A ∩ co W) := by
  refine ⟨fun _ hx ↦ hA (ZFSet.mem_inter.mp hx).1, fun N hN ↦ ?_⟩
  by_contra! hno
  exact h ⟨N, hN, fun n hn hNn ↦ by_contra fun hW ↦
    hno n (ZFSet.mem_inter.mpr ⟨hn, mem_co.mpr ⟨hA hn, hW⟩⟩) hNn⟩

namespace FarRel

variable (S : FarRel V R)

include S

theorem symm (hA : A ∈ reals V) (hC : C ∈ reals V) (h : Far R A C) : Far R C A :=
  S.far.1 A hA C hC h

theorem mono (hA : A ∈ reals V) (hA' : A' ∈ reals V) (hC : C ∈ reals V) (hs : A ⊆ A')
    (h : Far R A' C) : Far R A C := S.far.2.2.1 A hA A' hA' C hC hs h

theorem mono_right (hA : A ∈ reals V) (hC : C ∈ reals V) (hC' : A' ∈ reals V) (hs : C ⊆ A')
    (h : Far R A A') : Far R A C :=
  S.symm hC hA (S.mono hC hC' hA hs (S.symm hA hC' h))

theorem union (hA : A ∈ reals V) (hA' : A' ∈ reals V) (hC : C ∈ reals V)
    (h : Far R A C) (h' : Far R A' C) : Far R (A ∪ A') C :=
  S.far.2.2.2.1 A hA A' hA' C hC _ (union_reals hA hA') rfl h h'

theorem between (hA : A ∈ reals V) (hC : C ∈ reals V) (h : Far R A C) :
    ∃ D ∈ reals V, Far R A D ∧ Far R (co D) C := by
  obtain ⟨D, hD, h1, E, hE, hED, h2⟩ := S.far.2.2.2.2 A hA C hC h
  obtain rfl : E = co D := ZFSet.ext fun n ↦ ⟨fun hn ↦ mem_co.mpr ⟨sub_omega hE hn,
    (hED n (sub_omega hE hn)).mp hn⟩, fun hn ↦ (hED n (mem_co.mp hn).1).mpr (mem_co.mp hn).2⟩
  exact ⟨D, hD, h1, h2⟩

/-- A set which is far from the complement of `W` is contained in `W`. -/
theorem subset (hW : W ∈ reals V) (hF : F ∈ reals V) (h : Far R (co W) F) : F ⊆ W :=
  fun n hn ↦ by_contra fun hnW ↦
    S.far.2.1 _ (co_mem hW) _ hF h n (mem_co.mpr ⟨sub_omega hF hn, hnW⟩) hn

theorem co_inter (hW : W ∈ reals V) (hW' : W' ∈ reals V) (hF : F ∈ reals V)
    (h : Far R (co W) F) (h' : Far R (co W') F) : Far R (co (W ∩ W')) F :=
  S.mono (co_mem (inter_reals hW hW')) (union_reals (co_mem hW) (co_mem hW')) hF co_inter_subset
    (S.union (co_mem hW) (co_mem hW') hF h h')

end FarRel

namespace Setting

variable (S : Setting V R k B)

include S

theorem in_reals (h : In k ξ W) : ξ ∈ aleph1In V ∧ W ∈ reals V :=
  ZFSet.pair_mem_prod.mp (S.filt_sub h)

theorem seq_reals (hα : α ∈ aleph1In V) : apply B α ∈ reals V := apply_mem_codomain S.seq_func hα

theorem in_of_inside (hW : W ∈ reals V) (h : Inside V R k ξ W) : In k ξ W := by
  obtain ⟨F, hF, hFk, h⟩ := h
  exact S.up hFk hW (.of_subset (S.subset hW hF h))

theorem inside_inter (hW : W ∈ reals V) (hW' : W' ∈ reals V) (h : Inside V R k ξ W)
    (h' : Inside V R k ξ W') : Inside V R k ξ (W ∩ W') := by
  obtain ⟨F, hF, hFk, h⟩ := h
  obtain ⟨F', hF', hFk', h'⟩ := h'
  have hi := inter_reals hF hF'
  exact ⟨F ∩ F', hi, S.inter hFk hFk', S.co_inter hW hW' hi
    (S.mono_right (co_mem hW) hi hF (fun _ h ↦ (ZFSet.mem_inter.mp h).1) h)
    (S.mono_right (co_mem hW') hi hF' (fun _ h ↦ (ZFSet.mem_inter.mp h).2) h')⟩

/-- A larger number gives an almost smaller set. -/
theorem seq_le (hβ : β ∈ aleph1In V) (h : α ⊆ β) (hα : α ∈ aleph1In V) :
    AlmostSubset (apply B β) (apply B α) := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα)
    (isOrdinal_aleph1In.mem hβ) with h' | rfl | h'
  · exact S.seq_anti hβ h'
  · exact .of_subset fun _ h ↦ h
  · exact (ZFSet.mem_irrefl _ (h h')).elim

/-- An ultrafilter inside `O` which contains the first members of the sequence shows that `O` is
good. -/
theorem good_of_inside (h : Inside V R k ξ O)
    (hB : ∀ α ∈ δ, In k ξ (apply B α)) : Good V R B δ O := by
  obtain ⟨F, hF, hFk, h⟩ := h
  exact ⟨F, hF, h, fun α hα ↦ S.infinite (S.inter hFk (hB α hα))⟩

/-- An ultrafilter containing `W` contains no member of the sequence almost contained in a set far
from `W`. -/
theorem not_in_of_far (hW : W ∈ reals V) (hb : b ∈ reals V)
    (h : Far R W b) (hξ : In k ξ W) (hs : AlmostSubset (apply B β) b) : ¬ In k ξ (apply B β) := by
  intro hξB
  obtain ⟨n, hn, -⟩ := (S.infinite (S.inter hξ (S.up hξB hb hs))).2 _ ZFSet.omega_zero
  obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hn
  exact S.far.2.1 W hW b hb h n h1 h2

omit S in
theorem inside_iff (hW : W ∈ reals V) : Inside V R k ξ W ↔ ∃ F ∈ reals V, ZFSet.pair ξ F ∈ k ∧
    ∃ C ∈ reals V, (∀ n ∈ ZFSet.omega.{u}, (n ∈ C → n ∉ W) ∧ (n ∉ W → n ∈ C)) ∧
      ZFSet.pair C F ∈ R := by
  constructor
  · rintro ⟨F, hF, hFk, h⟩
    exact ⟨F, hF, hFk, co W, co_mem hW, fun n hn ↦ ⟨fun h ↦ (mem_co.mp h).2,
      fun h ↦ mem_co.mpr ⟨hn, h⟩⟩, h⟩
  · rintro ⟨F, hF, hFk, C, hC, h, h'⟩
    obtain rfl : C = co W := ZFSet.ext fun n ↦ ⟨fun hn ↦ mem_co.mpr ⟨sub_omega hC hn,
      (h n (sub_omega hC hn)).1 hn⟩, fun hn ↦ (h n (mem_co.mp hn).1).2 (mem_co.mp hn).2⟩
    exact ⟨F, hF, hFk, h'⟩

theorem in_apply_iff (hβ : β ∈ aleph1In V) : In k ξ (apply B β) ↔
    ∃ b ∈ reals V, ZFSet.pair β b ∈ B ∧ ZFSet.pair ξ b ∈ k := by
  have hF := isFunction_of_isFunc S.seq_func
  constructor
  · exact fun h ↦ ⟨_, S.seq_reals hβ, pair_apply_mem hF
      ((dom_eq_of_isFunc S.seq_func).symm ▸ hβ), h⟩
  · rintro ⟨b, -, h, h'⟩
    rwa [← apply_eq_of_mem hF h] at h'

/-- A good set contains a smaller good set which is far from its complement. -/
theorem Good.shrink (hO : O ∈ reals V) (h : Good V R B δ O) :
    ∃ O' ∈ reals V, Far R (co O) O' ∧ Good V R B δ O' := by
  obtain ⟨K, hK, h, hm⟩ := h
  obtain ⟨O', hO', h1, h2⟩ := S.between (co_mem hO) hK h
  exact ⟨O', hO', h1, K, hK, h2, hm⟩

end Setting

/-! ### Definability -/

/-- The value of a fixed function is definable. -/
theorem definable_apply {f : ZFSet.{u}} (hf : f ∈ V) :
    Definable2 V fun y x ↦ y = apply f x := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ z ∈ ρ 0, ∃ b ∈ ran (ρ 2),
      ZFSet.pair (ρ 1) b ∈ ρ 2 ∧ z ∈ b) ∧ ∀ b ∈ ran (ρ 2), ZFSet.pair (ρ 1) b ∈ ρ 2 →
        ∀ z ∈ b, z ∈ ρ 0) :=
    (PureDelta0.ball 0 (.bex_ran 3 ((PureDelta0.pair_mem 3 0 4).and (.mem 1 0)))).and
      (PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 2 0 3).and
        (.bex 0 (PureDelta0.mem 0 2).not))).not |>.of_iff fun ρ ↦ by
          simp only [envCons_zero, envCons_succ]
          refine and_congr Iff.rfl ?_
          push Not
          rfl
  refine (h.toDefinable2 (M := V) [f] (by simpa using hf)).of_iff fun ρ _ ↦ ?_
  change _ ↔ ρ 0 = apply f (ρ 1)
  have hm {z} : z ∈ apply f (ρ 1) ↔ ∃ b ∈ ran f, ZFSet.pair (ρ 1) b ∈ f ∧ z ∈ b := by
    unfold apply
    simp only [ZFSet.mem_sUnion, ZFSet.mem_sep, and_assoc]
  constructor
  · rintro ⟨h1, h2⟩
    exact ZFSet.ext fun z ↦ ⟨fun hz ↦ hm.mpr (h1 z hz), fun hz ↦
      let ⟨b, hb, h, h'⟩ := hm.mp hz
      h2 b hb h z h'⟩
  · intro he
    exact ⟨fun z hz ↦ hm.mp (he ▸ hz), fun b hb h z hz ↦ he ▸ hm.mpr ⟨b, hb, h, hz⟩⟩

/-- Intersections are definable. -/
theorem definable_inter : Definable3 V fun y a b : ZFSet.{u} ↦ y = a ∩ b := by
  have h : Definable3 V fun y a b : ZFSet.{u} ↦
      (∀ z ∈ y, z ∈ a ∧ z ∈ b) ∧ ∀ z ∈ a, z ∈ b → z ∈ y := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun z ↦ ?_, fun he ↦ ?_⟩
  · rw [ZFSet.mem_inter]
    exact ⟨h1 z, fun h ↦ h2 z h.1 h.2⟩
  · exact ⟨fun z hz ↦ ZFSet.mem_inter.mp (he ▸ hz), fun z h h' ↦
      he ▸ ZFSet.mem_inter.mpr ⟨h, h'⟩⟩

/-- Complements are definable. -/
theorem definable_co : Definable2 V fun y a : ZFSet.{u} ↦ y = co a := by
  have h : Definable2 V fun y a : ZFSet.{u} ↦
      (∀ z ∈ y, z ∈ ZFSet.omega ∧ z ∉ a) ∧ ∀ z ∈ ZFSet.omega, z ∉ a → z ∈ y := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun z ↦ ?_, fun he ↦ ?_⟩
  · rw [mem_co]
    exact ⟨h1 z, fun h ↦ h2 z h.1 h.2⟩
  · exact ⟨fun z hz ↦ mem_co.mp (he ▸ hz), fun z h h' ↦ he ▸ mem_co.mpr ⟨h, h'⟩⟩

variable {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem defTerm_apply {f : ZFSet.{u}} (hf : f ∈ V) (ht : DefTerm V t) :
    DefTerm V fun ρ ↦ apply f (t ρ) :=
  .app1 (definable_apply hf) (fun _ h ↦ apply_mem hf h) ht

theorem defTerm_inter (ht : DefTerm V t) (hs : DefTerm V s) : DefTerm V fun ρ ↦ t ρ ∩ s ρ :=
  .app2 definable_inter (fun _ h _ h' ↦ inter_mem h h') ht hs

theorem defTerm_co (ht : DefTerm V t) : DefTerm V fun ρ ↦ co (t ρ) :=
  .app1 definable_co (fun _ h ↦ sdiff_mem omega_mem h) ht

theorem Setting.definable_inside (S : Setting V R k B) : Definable2 V (Inside V R k) := by
  have := S.rel_mem
  have := S.filt_mem
  have := reals_mem (V := V)
  unfold Inside In Far
  refine DefinablePred.bex' (.const reals_mem) (.and ?_ ?_)
  · zfdef
  · exact .mem' (.pair (defTerm_co (.var 2)) (.var 0)) (.const S.rel_mem)

theorem Setting.definable_good (S : Setting V R k B) (hδ : δ ∈ V) :
    Definable1 V (Good V R B δ) := by
  unfold Good Meets Far
  refine DefinablePred.bex' (.const reals_mem) (.and ?_ (.ball' (.const hδ) ?_))
  · exact .mem' (.pair (defTerm_co (.var 1)) (.var 0)) (.const S.rel_mem)
  · exact definable1_infiniteSubOmega.app
      (defTerm_inter (.var 1) (defTerm_apply S.seq_mem (.var 0)))

end TopologyByExample.Forcing.FarRelationRows
