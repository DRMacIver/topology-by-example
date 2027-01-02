/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Model.PairingNaturals
import TopologyByExample.Forcing.Model.Reachability
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable generation in ZF

Code the root by zero and a step by the successor of a pairing of the previous code
and the label. The graph of reachable pairs is internal. We only need that each state
has some unambiguous code, so no choice of a derivation for every state is needed.

The finite function lemma was written by Gemini (Google's AI model) and Claude
(Anthropic's AI model). The other proofs were written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- Finite products of countable sets are countable in ZF. -/
theorem isCountableIn_prod {a b : ZFSet.{u}} (haM : a ∈ M) (hbM : b ∈ M)
    (ha : IsCountableIn M a) (hb : IsCountableIn M b) : IsCountableIn M (ZFSet.prod a b) :=
  hasInjectionIn_trans (prod_mem haM hbM) (prod_mem omega_mem omega_mem) omega_mem
    (hasInjectionIn_prod_map haM hbM omega_mem omega_mem ha hb) hasInjectionIn_omega_prod_omega

/-- Singletons are countable. -/
theorem isCountableIn_singleton {x : ZFSet.{u}} (hx : x ∈ M) :
    IsCountableIn M ({x} : ZFSet.{u}) :=
  isCountableIn_of_finite (singleton_mem hx) (by simp)

/-- Tag the left and right halves of a binary union. Give overlaps to the left.
Only the two given injections are used, so the common target need not be well-orderable. -/
theorem hasInjectionIn_union_tags {a b X : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hX : X ∈ M)
    (hca : HasInjectionIn M a X) (hcb : HasInjectionIn M b X) :
    HasInjectionIn M (a ∪ b) (ZFSet.prod ZFSet.omega X) := by
  have hω := omega_mem (M := M)
  obtain ⟨f, hf, hfi⟩ := hca
  obtain ⟨g, hg, hgi⟩ := hcb
  let R (x t : ZFSet.{u}) := (x ∈ a ∧ t = ZFSet.pair (zfNat 0) (apply f x)) ∨
    (x ∉ a ∧ x ∈ b ∧ t = ZFSet.pair (zfNat 1) (apply g x))
  have h₀ := zfNat_mem (M := M) 0
  have h₁ := zfNat_mem (M := M) 1
  refine hasInjectionIn_of_unique (union_mem ha hb) (prod_mem hω hX)
    (P := R) (by unfold R; zfdef) ?_ ?_ ?_
  · intro x hx
    by_cases h : x ∈ a
    · exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, apply_mem_codomain hfi.1 h⟩,
        .inl ⟨h, rfl⟩⟩
    · have k := (ZFSet.mem_union.mp hx).resolve_left h
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1, apply_mem_codomain hgi.1 k⟩,
        .inr ⟨h, k, rfl⟩⟩
  · rintro _ _ _ _ _ _ (⟨h, rfl⟩ | ⟨h, _, rfl⟩) (⟨k, rfl⟩ | ⟨k, _, rfl⟩)
    · rfl
    · exact (k h).elim
    · exact (h k).elim
    · rfl
  rintro x _ y _ t _ (⟨hx, rfl⟩ | ⟨_, hx, rfl⟩) (⟨hy, e⟩ | ⟨_, hy, e⟩)
  · exact hfi.apply_inj hx hy (ZFSet.pair_inj.mp e).2
  · exact (Nat.zero_ne_one (zfNat_injective (ZFSet.pair_inj.mp e).1)).elim
  · exact (Nat.zero_ne_one (zfNat_injective (ZFSet.pair_inj.mp e).1.symm)).elim
  · exact hgi.apply_inj hx hy (ZFSet.pair_inj.mp e).2

/-- The union of two countable sets is countable. -/
theorem isCountableIn_union {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hca : IsCountableIn M a) (hcb : IsCountableIn M b) : IsCountableIn M (a ∪ b) :=
  hasInjectionIn_trans (union_mem ha hb) (prod_mem omega_mem omega_mem) omega_mem
    (hasInjectionIn_union_tags ha hb omega_mem hca hcb) hasInjectionIn_omega_prod_omega

/-- A countable set with one more element is countable. -/
theorem isCountableIn_insert {x a : ZFSet.{u}} (hx : x ∈ M) (ha : a ∈ M)
    (hca : IsCountableIn M a) : IsCountableIn M (insert x a) := by
  rw [ZFSet.insert_eq]
  exact isCountableIn_union (singleton_mem hx) ha (isCountableIn_singleton hx) hca

/-- Pairs are countable. -/
theorem isCountableIn_upair {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) :
    IsCountableIn M ({x, y} : ZFSet.{u}) :=
  isCountableIn_insert hx (singleton_mem hy) (isCountableIn_singleton hy)

/-- States generated from one root by countably many definable deterministic steps. -/
theorem isCountableIn_of_generated {X A r : ZFSet.{u}} (hX : X ∈ M) (hA : A ∈ M)
    (hc : IsCountableIn M A) (hr : r ∈ X) {step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable3 M step)
    (hu : ∀ x ∈ X, ∀ a ∈ A, ∀ y ∈ X, ∀ z ∈ X, step x a y → step x a z → y = z)
    (hg : ∀ P : ZFSet.{u} → Prop, P r →
      (∀ x ∈ X, ∀ a ∈ A, ∀ y ∈ X, step x a y → P x → P y) → ∀ y ∈ X, P y) :
    IsCountableIn M X := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨p, hp, hi⟩ := isCountableIn_prod hw hA isCountableIn_omega hc
  let next (n a : ZFSet.{u}) := insert (apply p (ZFSet.pair n a)) (apply p (ZFSet.pair n a))
  have hn {n a : ZFSet.{u}} (h : n ∈ ZFSet.omega) (ha : a ∈ A) : next n a ∈ ZFSet.omega :=
    ZFSet.omega_succ (apply_mem_codomain hi.1 (ZFSet.pair_mem_prod.mpr ⟨h, ha⟩))
  have hne (n a : ZFSet.{u}) : next n a ≠ ∅ :=
    fun h ↦ ZFSet.notMem_empty (apply p (ZFSet.pair n a)) (by rw [← h]; exact ZFSet.mem_insert _ _)
  let E (u v : ZFSet.{u}) := ∃ x ∈ X, ∃ n ∈ ZFSet.omega, ∃ a ∈ A, ∃ y ∈ X,
    u = ZFSet.pair x n ∧ v = ZFSet.pair y (next n a) ∧ step x a y
  have he : Definable2 M E := by unfold E next; zfdef [hd]
  obtain ⟨R, hR, -, h⟩ := exists_reachable_mem (prod_mem hX hw)
    (ZFSet.pair_mem_prod.mpr ⟨hr, ZFSet.omega_zero⟩) he
  let code (x n : ZFSet.{u}) := ZFSet.pair x n ∈ R ∧ ∀ y ∈ X, ZFSet.pair y n ∈ R → y = x
  refine (isCountableIn_omega.wellOrderable hw).injection hX hw (P := code)
    (by unfold code; zfdef) (hg (fun x ↦ ∃ n ∈ ZFSet.omega, code x n) ?_ ?_)
    (fun _ _ _ hy _ _ hx h ↦ (hx.2 _ hy h.1).symm)
  · refine ⟨_, ZFSet.omega_zero,
      (h _ (ZFSet.pair_mem_prod.mpr ⟨hr, ZFSet.omega_zero⟩)).mpr (.inl rfl), ?_⟩
    intro y hy hyR
    rcases (h _ (ZFSet.pair_mem_prod.mpr ⟨hy, ZFSet.omega_zero⟩)).mp hyR with e |
      ⟨_, -, _, -, n, -, a, -, _, -, -, e, -⟩
    · exact (ZFSet.pair_inj.mp e).1
    exact (hne n a (ZFSet.pair_inj.mp e).2.symm).elim
  · rintro x hx a ha y hy hs ⟨n, hn', hxR, hu'⟩
    refine ⟨_, hn hn' ha, (h _ (ZFSet.pair_mem_prod.mpr ⟨hy, hn hn' ha⟩)).mpr
      (.inr ⟨_, hxR, x, hx, n, hn', a, ha, y, hy, rfl, rfl, hs⟩), ?_⟩
    intro z hz hzR
    rcases (h _ (ZFSet.pair_mem_prod.mpr ⟨hz, hn hn' ha⟩)).mp hzR with e |
      ⟨_, hwR, w, hw', m, hm, b, hb, z', -, rfl, e, hs'⟩
    · exact (hne n a (ZFSet.pair_inj.mp e).2).elim
    obtain ⟨rfl, heq⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hi.apply_inj
      (ZFSet.pair_mem_prod.mpr ⟨hn', ha⟩) (ZFSet.pair_mem_prod.mpr ⟨hm, hb⟩)
      (insert_self_inj heq))
    obtain rfl := hu' _ hw' hwR
    exact hu _ hx _ ha _ hz _ hy hs' hs

/-- A countable set has countably many finite subsets in ZF. -/
theorem isCountableIn_finSubsetsIn {A : ZFSet.{u}} (hA : A ∈ M) (hACnt : IsCountableIn M A) :
    IsCountableIn M (finSubsetsIn M A) := by
  refine isCountableIn_of_generated (finSubsetsIn_mem hA) hA hACnt (empty_mem_finSubsetsIn hA)
    (step := fun F a G ↦ G = insert a F) (by zfdef)
    (fun _ _ _ _ _ _ _ _ h h' ↦ h.trans h'.symm) fun P he hi ↦ ?_
  exact finSubsetsIn_induction hA P he fun F hf a ha ↦
    hi F hf a ha _ (insert_mem_finSubsetsIn hA ha hf) rfl

/-- There are countably many finite sets of natural numbers. -/
theorem isCountableIn_finSubsetsIn_omega : IsCountableIn M (finSubsetsIn M ZFSet.omega) :=
  isCountableIn_finSubsetsIn omega_mem isCountableIn_omega

/-- If `R ∈ M` is finite and `C ∈ M` is countable, then `funsIn M R C` is countable in `M`. -/
theorem isCountableIn_funsIn_of_isFiniteIn {R C : ZFSet.{u}} (hRM : R ∈ M) (hCM : C ∈ M)
    (hRFin : IsFiniteIn M R) (hCCnt : IsCountableIn M C) :
    IsCountableIn M (funsIn M R C) := by
  have hR := isCountableIn_of_isFiniteIn hRM hRFin
  have hP := prod_mem hRM hCM
  refine isCountableIn_of_subset (funsIn_mem hRM hCM) (finSubsetsIn_mem hP) (fun f hf ↦ ?_)
    (isCountableIn_finSubsetsIn hP (isCountableIn_prod hRM hCM hR hCCnt))
  obtain ⟨hfM, hff⟩ := (mem_funsIn hRM hCM).mp hf
  refine (mem_finSubsetsIn hP).mpr ⟨hfM, hff.1, isFiniteIn_of_finite hfM
    ((hRFin.finite.image fun x ↦ ZFSet.pair x (apply f x)).subset fun z hz ↦ ?_)⟩
  obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
  exact ⟨x, hx, congrArg _ (apply_eq_of_mem (isFunction_of_isFunc hff) hz)⟩

end TopologyByExample.Forcing
