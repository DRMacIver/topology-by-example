/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Step
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.PPoint.CH

/-!
# An ultrafilter that keeps an unbounded family unbounded

Under the continuum hypothesis enumerate in type ω₁ the relations between stems and pairs of
natural numbers. At each stage promise the current relation if this is consistent with the earlier
promises. The sets that are promised form a free ultrafilter, and every relation whose rows are all
positive for it has been promised.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O S L E r B C F T V U : ZFSet.{u}}

/-- A free ultrafilter on ω in the model such that every relation with positive rows meets some
function of the family everywhere. -/
structure Preserving (N : Set ZFSet.{u}) (O S L E B U : ZFSet.{u}) : Prop where
  /-- The ultrafilter belongs to the model. -/
  mem : U ∈ N
  /-- Its members are sets of natural numbers. -/
  subset : ∀ A ∈ U, A ⊆ ZFSet.omega
  /-- The whole set is a member. -/
  omega : ZFSet.omega ∈ U
  /-- It is closed under intersections. -/
  inter : ∀ A ∈ U, ∀ A' ∈ U, A ∩ A' ∈ U
  /-- It decides every set of the model. -/
  dichotomy : ∀ A ∈ N, A ⊆ ZFSet.omega → A ∈ U ∨ ZFSet.omega \ A ∈ U
  /-- Its members are unbounded. -/
  unbounded : ∀ A ∈ U, ∀ m ∈ ZFSet.omega, ∃ k ∈ A, m ⊆ k
  /-- Relations with positive rows are met by one function of the family. -/
  keep : ∀ D ∈ N, (∀ A ∈ U, ∀ s ∈ S, ∀ n ∈ ZFSet.omega, ∃ t ∈ S, Reach L E s t A ∧
      ∃ v ∈ ZFSet.omega, ZFSet.pair t (ZFSet.pair n v) ∈ D) →
    ∃ ξ ∈ O, ∀ A ∈ U, ∀ s ∈ S, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ⊆ n ∧
      ∃ t ∈ S, Reach L E s t A ∧ ∃ v ∈ ZFSet.omega, ZFSet.pair t (ZFSet.pair n v) ∈ D ∧
        ZFSet.pair ξ (ZFSet.pair n v) ∈ B

/-- Under the continuum hypothesis the subsets of a countable set are enumerated in type ω₁. -/
theorem exists_enumeration (hch : CHIn N) {X : ZFSet.{u}} (hX : X ∈ N)
    (hc : IsCountableIn N X) :
    ∃ C ∈ N, ∀ D ∈ N, D ⊆ X → ∃ α ∈ aleph1In N, ∀ x, ZFSet.pair α x ∈ C ↔ x ∈ D := by
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hP := powersetIn_mem hX
  have hPω := powersetIn_mem hωN
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_trans h1 hPω hP (chIn_iff_hasSurjectionIn.mp hch)
    (hasSurjectionIn_of_hasInjectionIn hP hPω
      ((mem_powersetIn hX).mpr ⟨empty_mem N, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩)
      (hasInjectionIn_powersetIn_of_hasInjectionIn hX hωN hc))
  refine ⟨ZFSet.sep (fun p ↦ ∃ α ∈ aleph1In N, ∃ x ∈ X, p = ZFSet.pair α x ∧
    ∃ D ∈ powersetIn N X, ZFSet.pair α D ∈ e ∧ x ∈ D) (ZFSet.prod (aleph1In N) X), ?_, ?_⟩
  · refine sep_mem' (prod_mem h1 hX) ?_
    zfdef
  intro D hD hDX
  obtain ⟨α, hα, hαD⟩ := hes D ((mem_powersetIn hX).mpr ⟨hD, hDX⟩)
  refine ⟨α, hα, fun x ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨-, α', _, x', _, heq, D', _, hD', hx⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    rwa [(isFunction_of_isFunc hef).2 _ _ _ hαD hD']
  · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hDX h⟩, α, hα, x, hDX h, rfl, D,
      (mem_powersetIn hX).mpr ⟨hD, hDX⟩, hαD, h⟩

/-- The empty set of promises is consistent. -/
theorem consistent_empty : Consistent N O S L E B C ∅ := by
  intro k hk h hh hf
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  by_contra! hno
  have hbd : ∀ c < k, ∃ b : ℕ, ∀ x : ℕ, ZFSet.pair (zfNat x) (zfNat c) ∈ h → x < b := by
    intro c hc
    have hcN : (zfNat c : ZFSet.{u}) ∈ N := trans omega_mem (zfNat_mem_omega c)
    obtain ⟨m, hm, hb⟩ | ⟨_, _, _, _, hF, _⟩ := hno _ (zfNat_mem_iff.mpr hc) _
      (fibre_mem hh hcN) (fun _ h ↦ (ZFSet.mem_sep.mp h).1)
      (fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx))
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨m, fun x hx ↦ zfNat_mem_iff.mp (hb _ (ZFSet.mem_sep.mpr ⟨zfNat_mem_omega x, hx⟩))⟩
    · exact (ZFSet.notMem_empty _ hF).elim
  obtain ⟨b, hb⟩ := exists_common_bound (fun _ _ _ hbc h x hx ↦ (h x hx).trans_le hbc) k hbd
  obtain ⟨c, hc, -⟩ := hf.2 _ (zfNat_mem_omega b)
  have hck := (ZFSet.pair_mem_prod.mp (hf.1 hc)).2
  obtain ⟨c, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hck)
  exact lt_irrefl _ (hb c (zfNat_mem_iff.mp hck) b hc)

/-- The requirement on the value at `α` of the sequence of promises, given the earlier ones. -/
private def Choice (N : Set ZFSet.{u}) (O S L E B C α f ξ : ZFSet.{u}) : Prop :=
  (ξ ∈ O ∧ Consistent N O S L E B C (insert (ZFSet.pair α ξ) f)) ∨
    (ξ = O ∧ ∀ η ∈ O, ¬ Consistent N O S L E B C (insert (ZFSet.pair α η) f))

private theorem exists_choices (hO : O ∈ N) (ho : ZFSet.IsOrdinal O) (hS : S ∈ N) (hL : L ∈ N)
    (hE : E ∈ N) (hB : B ∈ N) (hC : C ∈ N) :
    ∃ T ∈ N, ZFSet.IsFunc O (insert O O) T ∧
      ∀ α ∈ O, Choice N O S L E B C α (restrict T α) (apply T α) := by
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨T, hT, hTf, h⟩ := exists_recursion_of_definable (R := Choice N O S L E B C) hO ho
    (insert_mem hO hO) (ZFSet.mem_insert O O) (by
      unfold Definable3 Choice Consistent Fails Keeps Reach
      zfdef)
  refine ⟨T, hT, hTf, fun α hα ↦ h α hα ?_⟩
  by_cases hex : ∃ η ∈ O, Consistent N O S L E B C (insert (ZFSet.pair α η) (restrict T α))
  · obtain ⟨η, hη, h⟩ := hex
    exact ⟨η, ZFSet.mem_insert_of_mem _ hη, .inl ⟨hη, h⟩⟩
  · push Not at hex
    exact ⟨O, ZFSet.mem_insert _ _, .inr ⟨rfl, hex⟩⟩

/-- The set of all promises made is consistent. -/
private theorem consistent_all (ho : ZFSet.IsOrdinal O)
    (hTf : ZFSet.IsFunc O (insert O O) T)
    (hc : ∀ α ∈ O, Choice N O S L E B C α (restrict T α) (apply T α)) :
    Consistent N O S L E B C T := by
  have hfn := isFunction_of_isFunc hTf
  -- The promises up to `α`.
  let G (α : ZFSet.{u}) := insert (ZFSet.pair α (apply T α)) (restrict T α)
  have hsub {α β} (hβ : β ∈ O) (hαβ : α ∈ β) : G α ⊆ G β := by
    have hα := ho.isTransitive _ hβ hαβ
    intro p hp
    refine ZFSet.mem_insert_of_mem _ ?_
    rcases ZFSet.mem_insert_iff.mp hp with rfl | hp
    · exact pair_mem_restrict.mpr ⟨pair_apply_mem hfn ((dom_eq_of_isFunc hTf).symm ▸ hα), hαβ⟩
    · obtain ⟨hpT, x, hx, y, rfl⟩ := mem_restrict.mp hp
      exact pair_mem_restrict.mpr ⟨hpT, (ho.mem hβ).isTransitive _ hαβ hx⟩
  intro k hk h hh hf
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  by_contra! hno
  have hall : ∀ c ≤ k, ∃ F, Consistent N O S L E B C F ∧
      (F = ∅ ∨ ∃ α ∈ O, F = G α ∧ Consistent N O S L E B C (G α)) ∧
      ∀ i < c, Fails O S L E B C F
        (ZFSet.sep (fun x ↦ ZFSet.pair x (zfNat i) ∈ h) ZFSet.omega) := by
    intro c
    induction c with
    | zero => exact fun _ ↦ ⟨∅, consistent_empty, .inl rfl, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
    | succ c ih =>
      intro hck
      obtain ⟨F, hF, hFG, hFc⟩ := ih (Nat.le_of_succ_le hck)
      have hcN : (zfNat c : ZFSet.{u}) ∈ N := trans omega_mem (zfNat_mem_omega c)
      have hfail := hno _ (zfNat_mem_iff.mpr hck) _
        (fibre_mem hh hcN) (fun _ h ↦ (ZFSet.mem_sep.mp h).1)
        (fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx))
      have hlast {F' : ZFSet.{u}} (hsub : F ⊆ F') (h' : Fails O S L E B C F'
          (ZFSet.sep (fun x ↦ ZFSet.pair x (zfNat c) ∈ h) ZFSet.omega)) :
          ∀ i < c + 1, Fails O S L E B C F'
            (ZFSet.sep (fun x ↦ ZFSet.pair x (zfNat i) ∈ h) ZFSet.omega) := fun i hi ↦ by
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
        · exact (hFc i hi).mono hsub
        · exact h'
      obtain hbd | ⟨α, hα, ξ, hξ, hP, hs⟩ := hfail
      · exact ⟨F, hF, hFG, hlast (fun _ h ↦ h) (.inl hbd)⟩
      obtain rfl := apply_eq_of_mem hfn hP
      have hGα : Consistent N O S L E B C (G α) := by
        rcases hc α hα with h | ⟨h, -⟩
        · exact h.2
        · exact (ZFSet.mem_irrefl _ (h ▸ hξ : O ∈ O)).elim
      have hα' : Fails O S L E B C (G α)
          (ZFSet.sep (fun x ↦ ZFSet.pair x (zfNat c) ∈ h) ZFSet.omega) :=
        .inr ⟨α, hα, _, hξ, ZFSet.mem_insert _ _, hs⟩
      rcases hFG with rfl | ⟨β, hβ, rfl, _⟩
      · exact ⟨G α, hGα, .inr ⟨α, hα, rfl, hGα⟩,
          hlast (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) hα'⟩
      rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with hlt | rfl | hgt
      · exact ⟨G β, hF, .inr ⟨β, hβ, rfl, hF⟩, hlast (fun _ h ↦ h) (hα'.mono (hsub hβ hlt))⟩
      · exact ⟨G α, hGα, .inr ⟨α, hα, rfl, hGα⟩, hlast (fun _ h ↦ h) hα'⟩
      · exact ⟨G α, hGα, .inr ⟨α, hα, rfl, hGα⟩, hlast (hsub hα hgt) hα'⟩
  obtain ⟨F, hF, -, hFk⟩ := hall k le_rfl
  obtain ⟨c, hc, A, _, hAω, hA, hn⟩ := hF _ (zfNat_mem_omega k) h hh hf
  obtain ⟨c, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hc)
  exact hn ((hFk c (zfNat_mem_iff.mp hc)).anti fun x hx ↦
    ZFSet.mem_sep.mpr ⟨hAω hx, (hA x (hAω hx)).mp hx⟩)

/-- Under the continuum hypothesis there is an ultrafilter preserving an unbounded family. -/
theorem exists_preserving (hch : CHIn N) (hst : Stems N S L E r) (hB : B ∈ N)
    (hu : Unbounded N (aleph1In N) B)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ B) :
    ∃ U, Preserving N (aleph1In N) S L E B U := by
  obtain ⟨hS, hL, hE⟩ := And.intro hst.mem (And.intro hst.rel hst.new)
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have hO : aleph1In N ∈ N := aleph1In_mem
  have ho : ZFSet.IsOrdinal (aleph1In N) := isOrdinal_aleph1In
  have hX : ZFSet.prod S (ZFSet.prod ZFSet.omega ZFSet.omega) ∈ N :=
    prod_mem hS (prod_mem hωN hωN)
  obtain ⟨C, hC, henum⟩ := exists_enumeration hch hX (isCountableIn_prod hS (prod_mem hωN hωN)
    hst.countable (isCountableIn_prod hωN hωN isCountableIn_omega isCountableIn_omega))
  obtain ⟨V, hV⟩ := exists_pPoint_of_ch hch
  obtain ⟨T, hT, hTf, hc⟩ := exists_choices hO ho hS hL hE hB hC
  have hfn := isFunction_of_isFunc hTf
  obtain ⟨W, hω, hW⟩ := (consistent_all ho hTf hc).exists_ultrafilter
  -- A relation with positive rows has been promised.
  have hprom : ∀ α ∈ aleph1In N, (∀ A ∈ N, A ⊆ ZFSet.omega → {x | x ∈ A} ∈ W →
      ∀ s ∈ S, ∀ n ∈ ZFSet.omega, ∃ t ∈ S, Reach L E s t A ∧ ∃ v ∈ ZFSet.omega,
        ZFSet.pair α (ZFSet.pair t (ZFSet.pair n v)) ∈ C) → apply T α ∈ aleph1In N := by
    intro α hα hrow
    rcases hc α hα with h | ⟨-, hno⟩
    · exact h.1
    have hαN := trans hO hα
    have hTα := restrict_mem hT hαN
    have hcount : IsCountableIn N (restrict T α) := by
      have hαc := isCountableIn_of_mem_aleph1In hα
      have hr : ZFSet.IsFunc α (ran T) (restrict T α) := by
        refine ⟨fun p hp ↦ ?_, fun x hx ↦ ?_⟩
        · obtain ⟨hp, x, hx, y, rfl⟩ := mem_restrict.mp hp
          exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩
        · have hx' := (dom_eq_of_isFunc hTf).symm ▸ ho.isTransitive _ hα hx
          exact ⟨_, pair_mem_restrict.mpr ⟨pair_apply_mem hfn hx', hx⟩, fun y hy ↦
            (apply_eq_of_mem hfn (pair_mem_restrict.mp hy).1).symm⟩
      have hrc := isCountableIn_of_hasInjectionIn (ran_mem hTα) hαN
        (hasInjectionIn_ran_of_func hαN hTα hr) hαc
      refine isCountableIn_of_subset hTα (prod_mem hαN (ran_mem hTα)) (fun p hp ↦ ?_)
        (isCountableIn_prod hαN (ran_mem hTα) hαc hrc)
      obtain ⟨_, x, hx, y, rfl⟩ := mem_restrict.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩
    obtain ⟨ξ, hξ, h⟩ := exists_promise hst hO hB hC hTα hα hV hu hdown hcount hω
      (fun A hA hAω hAW hf ↦ hW A hA hAω hAW (hf.mono fun p hp ↦ (mem_restrict.mp hp).1)) hrow
    exact (hno ξ hξ h).elim
  have hkeep {A} (hA : A ∈ N) (hAω : A ⊆ ZFSet.omega) (hAW : {x | x ∈ A} ∈ W) {α}
      (hα : α ∈ aleph1In N) (hp : apply T α ∈ aleph1In N) {s} (hs : s ∈ S) {m}
      (hm : m ∈ ZFSet.omega) : Keeps S L E B C α (apply T α) s m A := by
    by_contra h
    exact hW A hA hAω hAW (.inr ⟨α, hα, _, hp, pair_apply_mem hfn
      ((dom_eq_of_isFunc hTf).symm ▸ hα), s, hs, m, hm, h⟩)
  -- The relation expressing that a set is met.
  let U := ZFSet.sep (fun A ↦ ∃ α ∈ aleph1In N, ∃ ξ ∈ aleph1In N, ZFSet.pair α ξ ∈ T ∧
    ∀ t ∈ S, ∀ n ∈ ZFSet.omega, ∀ v ∈ ZFSet.omega,
      ZFSet.pair α (ZFSet.pair t (ZFSet.pair n v)) ∈ C → ∃ k ∈ A,
        ZFSet.pair r (ZFSet.pair t k) ∈ E) (powersetIn N ZFSet.omega)
  have hrN := trans hS hst.root
  have hUN : U ∈ N := by
    refine sep_mem' (powersetIn_mem hωN) ?_
    zfdef
  have hU {A} : A ∈ U ↔ A ∈ N ∧ A ⊆ ZFSet.omega ∧ {x | x ∈ A} ∈ W := by
    refine ZFSet.mem_sep.trans ?_
    rw [mem_powersetIn hωN, and_assoc]
    refine and_congr_right fun hA ↦ and_congr_right fun hAω ↦ ⟨?_, fun hAW ↦ ?_⟩
    · rintro ⟨α, hα, ξ, hξ, hαξ, h⟩
      obtain rfl := apply_eq_of_mem hfn hαξ
      by_contra hno
      have hcW : {x | x ∈ ZFSet.omega \ A} ∈ W := by
        filter_upwards [hω, Ultrafilter.compl_mem_iff_notMem.mpr hno] with x hx hxA
        exact ZFSet.mem_sdiff.mpr ⟨hx, hxA⟩
      obtain ⟨n, hn, -, t, ht, hr, v, hv, hvC, -⟩ := hkeep (sdiff_mem hωN hA)
        (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1) hcW hα hξ hst.root ZFSet.omega_zero
      obtain ⟨k, hk, hke⟩ := h t ht n hn v hv hvC
      exact (ZFSet.mem_sdiff.mp (hr.2 k (hAω hk) hke)).2 hk
    · let D := ZFSet.sep (fun p ↦ ∃ t ∈ S, ∃ n ∈ ZFSet.omega, ∃ v ∈ ZFSet.omega,
        p = ZFSet.pair t (ZFSet.pair n v) ∧ ∃ k ∈ A, ZFSet.pair r (ZFSet.pair t k) ∈ E)
        (ZFSet.prod S (ZFSet.prod ZFSet.omega ZFSet.omega))
      have hD : D ∈ N := by
        refine sep_mem' hX ?_
        zfdef
      obtain ⟨α, hα, hαD⟩ := henum D hD fun _ h ↦ (ZFSet.mem_sep.mp h).1
      have hp := hprom α hα fun A' _ hA'ω hA'W s hs n hn ↦ by
        obtain ⟨k, hk, hk'⟩ := W.nonempty_of_mem (W.toFilter.inter_mem hAW hA'W)
        obtain ⟨t, ht, hst, hnew, hr⟩ := hst.add s hs k (hAω hk)
        refine ⟨t, ht, ⟨hst, fun j hj he ↦ hnew j hj he ▸ hk'⟩, ∅, ZFSet.omega_zero,
          (hαD _).mpr (ZFSet.mem_sep.mpr ⟨?_, t, ht, n, hn, ∅, ZFSet.omega_zero, rfl, k, hk, hr⟩)⟩
        exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.omega_zero⟩⟩
      refine ⟨α, hα, _, hp, pair_apply_mem hfn ((dom_eq_of_isFunc hTf).symm ▸ hα),
        fun t _ n _ v _ h ↦ ?_⟩
      obtain ⟨-, t', _, n', _, v', _, he, hk⟩ := ZFSet.mem_sep.mp ((hαD _).mp h)
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
      exact hk
  refine ⟨U, hUN, fun A hA ↦ (hU.mp hA).2.1, hU.mpr ⟨hωN, fun _ h ↦ h, hω⟩, ?_, ?_, ?_, ?_⟩
  · intro A hA A' hA'
    obtain ⟨hA, hAω, hAW⟩ := hU.mp hA
    obtain ⟨hA', _, hAW'⟩ := hU.mp hA'
    refine hU.mpr ⟨inter_mem hA hA', fun _ h ↦ hAω (ZFSet.mem_inter.mp h).1, ?_⟩
    filter_upwards [hAW, hAW'] with x hx hx' using ZFSet.mem_inter.mpr ⟨hx, hx'⟩
  · intro A hA hAω
    by_cases h : {x | x ∈ A} ∈ W
    · exact .inl (hU.mpr ⟨hA, hAω, h⟩)
    refine .inr (hU.mpr ⟨sdiff_mem hωN hA, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1, ?_⟩)
    filter_upwards [hω, Ultrafilter.compl_mem_iff_notMem.mpr h] with x hx hxA
    exact ZFSet.mem_sdiff.mpr ⟨hx, hxA⟩
  · intro A hA m hm
    obtain ⟨hA, hAω, hAW⟩ := hU.mp hA
    by_contra! hno
    refine hW A hA hAω hAW (.inl ⟨m, hm, fun k hk ↦ ?_⟩)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have h := hno k hk
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hAω hk)
    exact zfNat_mem_iff.mpr (not_le.mp fun hle ↦ h (zfNat_subset_iff.mpr hle))
  · intro D hD hrow
    have hD' : D ∩ ZFSet.prod S (ZFSet.prod ZFSet.omega ZFSet.omega) ∈ N := inter_mem hD hX
    obtain ⟨α, hα, hαD⟩ := henum _ hD' fun _ h ↦ (ZFSet.mem_inter.mp h).2
    have hp := hprom α hα fun A hA hAω hAW s hs n hn ↦ by
      obtain ⟨t, ht, hr, v, hv, h⟩ := hrow A (hU.mpr ⟨hA, hAω, hAW⟩) s hs n hn
      exact ⟨t, ht, hr, v, hv, (hαD _).mpr (ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr
        ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩⟩⟩)⟩
    refine ⟨_, hp, fun A hA s hs m hm ↦ ?_⟩
    obtain ⟨hA, hAω, hAW⟩ := hU.mp hA
    obtain ⟨n, hn, hmn, t, ht, hr, v, hv, hvC, hvB⟩ := hkeep hA hAω hAW hα hp hs hm
    exact ⟨n, hn, hmn, t, ht, hr, v, hv, (ZFSet.mem_inter.mp ((hαD _).mp hvC)).1, hvB⟩

end TopologyByExample.Forcing.CanjarIteration
