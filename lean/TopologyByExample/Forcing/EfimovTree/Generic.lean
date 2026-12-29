/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Sides
public import TopologyByExample.Forcing.IndependentSplitting.NewData
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# New reals split sets of levels

Let `H` be a generic filter on the finite partial functions from `ω₁` to `2`. Let `s` be a branch
of the ground model such that the reals at the places in a set `W` are blocks of the generic
function, and the reals at the other places belong to the ground model. Let `b` belong to `W`. If a
family of finite sets of places below `b` is named without mentioning block `b` and their
minimum levels are unbounded, then each bit occurs simultaneously at all levels of some
member of the family. A finite number of levels depends on only finitely many values at
earlier places.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel IndependentSplitting Runs
open Filling (pairSep_subset)

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {H : Set ZFSet.{u}}
  {I C K W s r r₀ d b i k p q : ZFSet.{u}}

/-- Some condition of the filter below `p` is defined on a given finite set. -/
theorem exists_decide (hX : IsGenExt N N' (cohen N) (cohenLe N) H) {A : Set ZFSet.{u}}
    (hA : A.Finite) (h : ∀ ξ ∈ A, ξ ∈ aleph1In N) (hp : p ∈ H) :
    ∃ q ∈ H, p ⊆ q ∧ ∀ ξ ∈ A, ∃ i ∈ two, ZFSet.pair ξ i ∈ q := by
  induction A, hA using Set.Finite.induction_on with
  | empty => exact ⟨p, hp, fun _ h ↦ h, fun _ h ↦ h.elim⟩
  | @insert ξ A _ _ ih =>
    obtain ⟨q, hq, hpq, h₁⟩ := ih fun ξ hξ ↦ h ξ (.inr hξ)
    have hξ := h ξ (.inl rfl)
    have hξN := trans aleph1In_mem hξ
    have h2N := two_mem N
    obtain ⟨r, hr, i, hi, h₂⟩ := hX.meets_dense (Φ := fun r ↦ ∃ i ∈ two, ZFSet.pair ξ i ∈ r)
      (by tvdef) fun r hr ↦ by
        by_cases h : ∃ i, ZFSet.pair ξ i ∈ r
        · obtain ⟨i, h⟩ := h
          exact ⟨r, hr, hX.le_refl r hr, i, (ZFSet.pair_mem_prod.mp ((mem_cohen.mp hr).2.1 h)).2, h⟩
        · push Not at h
          obtain ⟨q, hq, h₁, h₂⟩ := exists_cohen_extend hr (mem_two.mpr (.inl rfl))
            (Set.finite_singleton ξ) (fun _ h ↦ h ▸ hξ) fun _ h' j ↦ h' ▸ h j
          exact ⟨q, hq, pair_mem_cohenLe.mpr ⟨hq, hr, h₁⟩, _, mem_two.mpr (.inl rfl), h₂ ξ rfl⟩
    obtain ⟨t, ht, h₃, h₄⟩ := hX.directed q hq r hr
    have h₃ := (pair_mem_cohenLe.mp h₃).2.2
    refine ⟨t, ht, fun z hz ↦ h₃ (hpq hz), fun η hη ↦ ?_⟩
    rcases hη with rfl | hη
    · exact ⟨i, hi, (pair_mem_cohenLe.mp h₄).2.2 h₂⟩
    · obtain ⟨j, hj, h⟩ := h₁ η hη
      exact ⟨j, hj, h₃ h⟩

/-- The reals `r'` are compatible with the condition `q` at the places in `W`, and equal to `r₀` at
the other places before `b`. -/
private def Fits (O d W r₀ b q r' : ZFSet.{u}) : Prop :=
  ∀ c ∈ b, ∀ m ∈ ZFSet.omega.{u}, (c ∈ W → ∀ ξ ∈ O,
    ZFSet.pair (ZFSet.pair c m) ξ ∈ d → (ZFSet.pair ξ {∅} ∈ q → ZFSet.pair c m ∈ r') ∧
      (ZFSet.pair ξ ∅ ∈ q → ZFSet.pair c m ∉ r')) ∧
      (c ∉ W → (ZFSet.pair c m ∈ r' ↔ ZFSet.pair c m ∈ r₀))

/-- The condition `q` forces that the branches which leave `s` at `e` have the level `n`. -/
private def Forces (A A' O I d W r₀ s b q e n : ZFSet.{u}) : Prop :=
  ∀ r' ∈ A, ∀ C' ∈ A', Fits O d W r₀ b q r' → IsSides O I s r' C' → LevelAt I C' s b e n

private theorem definable_forces {A A' O : ZFSet.{u}} (hA : A ∈ N) (hA' : A' ∈ N) (hO : O ∈ N)
    (hI : I ∈ N) (hd : d ∈ N) (hW : W ∈ N) (hr₀ : r₀ ∈ N) (hs : s ∈ N) (hb : b ∈ N) :
    Definable3 N (Forces A A' O I d W r₀ s b) := by
  have h0 := empty_mem N
  have h1 := one_mem N
  have hw := omega_mem (M := N)
  have hF : Definable2 N (Fits O d W r₀ b) := by
    unfold Fits
    tvdef
  have hS : Definable2 N (IsSides O I s) := by
    unfold IsSides LevelAt Sep Tr
    tvdef
  have hL : Definable3 N (fun C e n ↦ LevelAt I C s b e n) := by
    unfold LevelAt Sep Tr
    tvdef
  unfold Forces
  tvdef [hF, hS, hL]

/-- The reals which the condition `q` describes, with the value `0` where it is not defined. -/
private theorem exists_fits (hd : IsBlocks N d) (hr₀ : r₀ ∈ N) (hW : W ∈ N) (hb : b ∈ aleph1In N)
    (hq : q ∈ cohen N) : ∃ r' ∈ powersetIn N (ZFSet.prod (aleph1In N) ZFSet.omega),
      (∀ p, p ⊆ q → Fits (aleph1In N) d W r₀ b p r') ∧ ∀ c ∈ b, ∀ m ∈ ZFSet.omega.{u},
        ZFSet.pair c m ∈ r' ↔
          (c ∉ W ∧ ZFSet.pair c m ∈ r₀) ∨ (c ∈ W ∧ ZFSet.pair (place d c m) {∅} ∈ q) := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hbN := trans hO hb
  have hdN := hd.mem
  have h1 := one_mem N
  have hbO := (isOrdinal_aleph1In (M := N)).isTransitive b hb
  have hqN := trans cohen_mem hq
  have hwm {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
      n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) := ZFSet.mem_insert_of_mem _ hn
  let r' := ZFSet.pairSep (fun c m ↦ c ∈ b ∧ ((c ∉ W ∧ ZFSet.pair c m ∈ r₀) ∨ (c ∈ W ∧
    ∃ ξ ∈ aleph1In N, ZFSet.pair (ZFSet.pair c m) ξ ∈ d ∧ ZFSet.pair ξ {∅} ∈ q)))
      (aleph1In N) ZFSet.omega
  have hr' : r' ∈ N := pairSep_mem (by tvdef) hO hw
  have hrm (c : ZFSet.{u}) (hc : c ∈ b) (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega.{u}) :
      ZFSet.pair c m ∈ r' ↔
        (c ∉ W ∧ ZFSet.pair c m ∈ r₀) ∨ (c ∈ W ∧ ZFSet.pair (place d c m) {∅} ∈ q) := by
    refine pair_mem_pairSep.trans ((and_iff_right (hbO hc)).trans
      ((and_iff_right hm).trans ((and_iff_right hc).trans (or_congr_right
        (and_congr_right fun _ ↦ ?_)))))
    exact ⟨fun ⟨ξ, _, h, h'⟩ ↦ (hd.pair_iff (hbO hc) (hwm hm)).mp h ▸ h', fun h ↦
      ⟨_, hd.place_mem (hbO hc) (hwm hm), (hd.pair_iff (hbO hc) (hwm hm)).mpr rfl, h⟩⟩
  refine ⟨r', (mem_powersetIn (prod_mem hO hw)).mpr ⟨hr', pairSep_subset⟩,
    fun p hpq c hc m hm ↦ ⟨fun hcW ξ _ hξ ↦ ?_, fun hcW ↦ ?_⟩, hrm⟩
  · obtain rfl := (hd.pair_iff (hbO hc) (hwm hm)).mp hξ
    rw [hrm c hc m hm]
    exact ⟨fun h ↦ .inr ⟨hcW, hpq h⟩, fun h h' ↦ h'.elim (fun h' ↦ h'.1 hcW) fun h' ↦
      zero_ne_one (cohen_unique hq (hpq h) h'.2)⟩
  · rw [hrm c hc m hm]
    exact ⟨fun h ↦ h.elim (·.2) fun h ↦ (hcW h.1).elim, fun h ↦ .inl ⟨hcW, h⟩⟩

/-- The reals of the branch `s` before `b` are blocks of the generic function at the places in `W`,
and given by `r₀` at the other places. -/
structure IsMixed (H : Set ZFSet.{u}) (d W r₀ b r : ZFSet.{u}) : Prop where
  /-- The new reals are blocks of the generic function. -/
  new : ∀ c ∈ b, c ∈ W → ∀ m ∈ ZFSet.omega.{u},
    ZFSet.pair c m ∈ r ↔ Bit H (place d c m) {∅}
  /-- The old reals are given by a set of the ground model. -/
  old : ∀ c ∈ b, c ∉ W → ∀ m ∈ ZFSet.omega.{u}, ZFSet.pair c m ∈ r ↔ ZFSet.pair c m ∈ r₀

/-- What is forced by a condition of the filter is true. -/
private theorem levelAt_of_forces (hX : IsGenExt N N' (cohen N) (cohenLe N) H)
    (hd : IsBlocks N d) (hI : IsNumbering (aleph1In N) I) (hIN : I ∈ N) (hsN : s ∈ N)
    (hr₀ : r₀ ∈ N) (hW : W ∈ N) (hC : IsSides (aleph1In N) I s r C) (hb : b ∈ aleph1In N)
    (hm : IsMixed H d W r₀ b r) {e n : ZFSet.{u}} (he : e ∈ b) (hn : n ∈ ZFSet.omega.{u})
    (hp : p ∈ H) (hf : Forces (powersetIn N (ZFSet.prod (aleph1In N) ZFSet.omega))
      (powersetIn N (ZFSet.prod (aleph1In N) (aleph1In N))) (aleph1In N) I d W r₀ s b p e n) :
    LevelAt I C s b e n := by
  have hO := aleph1In_mem (M := N)
  have ho : ZFSet.IsOrdinal (aleph1In N) := isOrdinal_aleph1In
  have hbO := ho.isTransitive b hb
  have hwm {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
      n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) := ZFSet.mem_insert_of_mem _ hn
  obtain ⟨n', hn', hl⟩ := hI.exists_levelAt (C := C) (s := s) hb he
  obtain ⟨P, hPf, hPb, hP'⟩ := hC.exists_finite ho hI hb he hn' hl
  obtain ⟨q, hq, hpq, hqd⟩ := exists_decide hX (hPf.image fun x ↦ place d x.1 x.2)
    (fun ξ ⟨x, hx, h⟩ ↦ h ▸ hd.place_mem (hbO (hPb x hx).1) (hwm (hPb x hx).2)) hp
  obtain ⟨r', hr', hfit, hrm⟩ := exists_fits hd hr₀ hW hb (hX.subset q hq)
  obtain ⟨C', hC'N, hC's, hC'⟩ := exists_isSides hIN hsN
    ((mem_powersetIn (prod_mem hO omega_mem)).mp hr').1
  have hl₁ := hf r' hr' C' ((mem_powersetIn (prod_mem hO hO)).mpr ⟨hC'N, hC's⟩) (hfit p hpq) hC'
  have hl₂ := hP' s r' C' hC' (fun _ _ ↦ Iff.rfl) fun x hx ↦ by
    obtain ⟨hc, hm'⟩ := hPb x hx
    rw [hrm _ hc _ hm']
    by_cases hcW : x.1 ∈ W
    · rw [hm.new _ hc hcW _ hm']
      refine ⟨fun h ↦ h.elim (fun h ↦ (h.1 hcW).elim) fun h ↦ ⟨q, hq, h.2⟩, fun h ↦ ?_⟩
      obtain ⟨j, -, hj⟩ := hqd _ ⟨x, hx, rfl⟩
      obtain rfl := Bit.unique hX h ⟨q, hq, hj⟩
      exact .inr ⟨hcW, hj⟩
    · rw [hm.old _ hc hcW _ hm']
      exact ⟨fun h ↦ h.elim (·.2) fun h ↦ (hcW h.1).elim, fun h ↦ .inl ⟨hcW, h⟩⟩
  exact hl₁.unique hl₂ hn hn' ▸ hl

/-- A condition extending two members of the filter decides any finite family of levels and
assigns one given bit at all of them, provided the two conditions leave these bits free. -/
private theorem exists_forces_finite (hX : IsGenExt N N' (cohen N) (cohenLe N) H)
    (hd : IsBlocks N d) (hI : IsNumbering (aleph1In N) I)
    (hC : IsSides (aleph1In N) I s r C) (hb : b ∈ aleph1In N)
    (hm : IsMixed H d W r₀ b r) {A A' L : ZFSet.{u}} (hL : L ∈ finSubsetsIn N b)
    (hl : ∀ e ∈ L, ∃ n ∈ ZFSet.omega.{u}, k ∈ n ∧ LevelAt I C s b e n)
    (hi : i ∈ two) (hp : p ∈ H) (hq : q ∈ H)
    (hfree : ∀ n ∈ ZFSet.omega.{u}, k ∈ n → ∀ j, ZFSet.pair (place d b n) j ∉ p ∧
      ZFSet.pair (place d b n) j ∉ q) :
    ∃ t ∈ cohen N, p ⊆ t ∧ q ⊆ t ∧ ∀ e ∈ L, ∃ n ∈ ZFSet.omega.{u}, k ∈ n ∧
      ZFSet.pair (place d b n) i ∈ t ∧ Forces A A' (aleph1In N) I d W r₀ s b t e n := by
  classical
  have ho : ZFSet.IsOrdinal (aleph1In N) := isOrdinal_aleph1In
  have hbO := ho.isTransitive b hb
  have hwm {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
      n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) := ZFSet.mem_insert_of_mem _ hn
  have hbN := trans aleph1In_mem hb
  have hLf := finite_of_mem_finSubsetsIn hbN hL
  have hLb := subset_of_mem_finSubsetsIn hbN hL
  choose! n hn hkn hlev using hl
  choose! P hPf hPb hP' using fun e he ↦
    hC.exists_finite ho hI hb (hLb he) (hn e he) (hlev e he)
  have hU := hLf.biUnion hPf
  obtain ⟨t, ht, ht₁, ht₂⟩ := hX.directed p hp q hq
  obtain ⟨v, hv, htv, hvd⟩ := exists_decide hX (hU.image fun x ↦ place d x.1 x.2)
    (by
      rintro _ ⟨x, hx, rfl⟩
      obtain ⟨e, he, hx⟩ := Set.mem_iUnion₂.mp hx
      exact hd.place_mem (hbO (hPb e he x hx).1) (hwm (hPb e he x hx).2)) ht
  let V := (fun e ↦ place d b (n e)) '' {e | e ∈ L}
  have hV : V.Finite := hLf.image _
  let v₁ := ZFSet.sep (fun z ↦ ∀ ξ ∈ V, ∀ j, z ≠ ZFSet.pair ξ j) v
  have hv₁ : v₁ ∈ cohen N := mem_cohen_of_subset (hX.subset v hv) ZFSet.sep_subset
  have hsub {x : ZFSet.{u}} (hxv : x ⊆ v)
      (h : ∀ ξ ∈ V, ∀ j, ZFSet.pair ξ j ∉ x) : x ⊆ v₁ := fun z hz ↦
    ZFSet.mem_sep.mpr ⟨hxv hz, fun ξ hξ j hj ↦ h ξ hξ j (hj ▸ hz)⟩
  obtain ⟨v₂, hv₂, h₁, h₂⟩ := exists_cohen_extend hv₁ hi hV
    (fun _ ⟨e, he, h⟩ ↦ h ▸ hd.place_mem hb (hwm (hn e he))) fun ξ hξ j hj ↦
      (ZFSet.mem_sep.mp hj).2 ξ hξ j rfl
  refine ⟨v₂, hv₂, ?_, ?_, fun e he ↦
    ⟨n e, hn e he, hkn e he, h₂ _ ⟨e, he, rfl⟩, ?_⟩⟩
  · exact fun _ hz ↦ h₁ (hsub (fun _ h ↦ htv ((pair_mem_cohenLe.mp ht₁).2.2 h))
      (fun _ ⟨e, he, h⟩ j ↦ h ▸ (hfree _ (hn e he) (hkn e he) j).1) hz)
  · exact fun _ hz ↦ h₁ (hsub (fun _ h ↦ htv ((pair_mem_cohenLe.mp ht₂).2.2 h))
      (fun _ ⟨e, he, h⟩ j ↦ h ▸ (hfree _ (hn e he) (hkn e he) j).2) hz)
  intro r' _ C' _ hfit hC'
  refine hP' e he s r' C' hC' (fun _ _ ↦ Iff.rfl) fun x hx ↦ ?_
  obtain ⟨hc, hm'⟩ := hPb e he x hx
  obtain ⟨hf₁, hf₂⟩ := hfit _ hc _ hm'
  by_cases hcW : x.1 ∈ W
  · obtain ⟨j, hj, hjv⟩ := hvd _ ⟨x, Set.mem_iUnion₂.mpr ⟨e, he, hx⟩, rfl⟩
    have hjv₂ : ZFSet.pair (place d x.1 x.2) j ∈ v₂ := by
      refine h₁ (ZFSet.mem_sep.mpr ⟨hjv, ?_⟩)
      rintro _ ⟨a, ha, rfl⟩ j' h
      have h' := (hd.place_inj (hbO hc) hb (hwm hm') (hwm (hn a ha)) (ZFSet.pair_inj.mp h).1).1
      exact ZFSet.mem_irrefl _ (h' ▸ hc)
    obtain ⟨h₃, h₄⟩ := hf₁ hcW _
      (hd.place_mem (hbO hc) (hwm hm')) ((hd.pair_iff (hbO hc) (hwm hm')).mpr rfl)
    rw [hm.new _ hc hcW _ hm']
    rcases mem_two.mp hj with rfl | rfl
    · exact ⟨fun h ↦ (h₄ hjv₂ h).elim, fun h ↦
        (zero_ne_one (Bit.unique hX ⟨v, hv, hjv⟩ h)).elim⟩
    · exact ⟨fun _ ↦ ⟨v, hv, hjv⟩, fun _ ↦ h₃ hjv₂⟩
  · rw [hf₂ hcW, hm.old _ hc hcW _ hm']

/-- Large numbers of the block `b` are not in the domain of a condition. -/
private theorem exists_free (hd : IsBlocks N d) (hb : b ∈ aleph1In N) (hp : p ∈ cohen N)
    (hk : k ∈ ZFSet.omega.{u}) : ∃ k' ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, k' ∈ n →
      k ∈ n ∧ ∀ j, ZFSet.pair (place d b n) j ∉ p := by
  have hwm {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
      n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) := ZFSet.mem_insert_of_mem _ hn
  have hfin : {n : ℕ | ∃ j, ZFSet.pair (place d b (zfNat n)) j ∈ p}.Finite := by
    refine Set.Finite.of_finite_image (f := fun n ↦ place d b (zfNat n))
      ((finite_dom_cohen hp).subset ?_) fun x _ y _ h ↦ ?_
    · rintro _ ⟨n, h, rfl⟩
      exact h
    · exact zfNat_injective (hd.place_inj hb hb (hwm (zfNat_mem_omega _))
        (hwm (zfNat_mem_omega _)) h).2
  obtain ⟨B, hB⟩ := hfin.bddAbove
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  refine ⟨zfNat (max k B), zfNat_mem_omega _, fun n hn hlt ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hlt := zfNat_mem_iff.mp hlt
  exact ⟨zfNat_mem_iff.mpr ((le_max_left _ _).trans_lt hlt), fun j hj ↦
    (hlt.trans_le ((hB ⟨j, hj⟩).trans (le_max_right _ _))).false⟩

/-- A real on a new block splits a family of finite sets of places simultaneously,
provided the family is given off the block and the minimum levels are unbounded. -/
theorem exists_level_bits (hX : IsGenExt N N' (cohen N) (cohenLe N) H) (hd : IsBlocks N d)
    (hI : IsNumbering (aleph1In N) I) (hIN : I ∈ N) (hsN : s ∈ N) (hr₀ : r₀ ∈ N) (hW : W ∈ N)
    (hC : IsSides (aleph1In N) I s r C) (hb : b ∈ aleph1In N) (hm : IsMixed H d W r₀ b r)
    (hK : K ∈ N) (hKp : ∀ p L, ZFSet.pair p L ∈ K → p ∈ cohen N ∧ L ∈ finSubsetsIn N b ∧
      ∀ m ∈ ZFSet.omega.{u}, ∀ j, ZFSet.pair (place d b m) j ∉ p)
    (hinf : ∀ k ∈ ZFSet.omega.{u}, ∃ L, ∃ p ∈ H, ZFSet.pair p L ∈ K ∧
      ∀ e ∈ L, ∃ n ∈ ZFSet.omega.{u}, k ∈ n ∧ LevelAt I C s b e n)
    (hi : i ∈ two) (hk : k ∈ ZFSet.omega.{u}) :
    ∃ L, ∃ p ∈ H, ZFSet.pair p L ∈ K ∧
      ∀ e ∈ L, ∃ n ∈ ZFSet.omega.{u}, k ∈ n ∧ Bit H (place d b n) i ∧ LevelAt I C s b e n := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hP := cohen_mem (N := N)
  have hbN := trans hO hb
  have hB := finSubsetsIn_mem hbN
  have hdN := hd.mem
  have hiN := trans (two_mem N) hi
  have hkN := trans hw hk
  have hwm {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
      n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) := ZFSet.mem_insert_of_mem _ hn
  have hfor := definable_forces (powersetIn_mem (prod_mem hO hw)) (powersetIn_mem (prod_mem hO hO))
    hO hIN hdN hW hr₀ hsN hbN
  let Φ (q : ZFSet.{u}) : Prop := ∃ p ∈ cohen N, ∃ L ∈ finSubsetsIn N b, ZFSet.pair p L ∈ K ∧
    (∀ z ∈ p, z ∈ q) ∧ ∀ e ∈ L, ∃ n ∈ ZFSet.omega.{u}, k ∈ n ∧ (∃ ξ ∈ aleph1In N,
      ZFSet.pair (ZFSet.pair b n) ξ ∈ d ∧ ZFSet.pair ξ i ∈ q) ∧
        Forces (powersetIn N (ZFSet.prod (aleph1In N) ZFSet.omega))
          (powersetIn N (ZFSet.prod (aleph1In N) (aleph1In N))) (aleph1In N) I d W r₀ s b q e n
  have hΦ : Definable1 N Φ := by
    unfold Φ
    generalize Forces (powersetIn N (ZFSet.prod (aleph1In N) ZFSet.omega))
      (powersetIn N (ZFSet.prod (aleph1In N) (aleph1In N))) (aleph1In N) I d W r₀ s b = Ψ at *
    tvdef [hfor]
  by_cases h : ∃ p ∈ H, Φ p
  · obtain ⟨t, ht, p, hp, L, hL, hpL, hpt, hall⟩ := h
    refine ⟨L, p, hX.upward t ht p hp (pair_mem_cohenLe.mpr ⟨hX.subset _ ht, hp, hpt⟩), hpL,
      fun e he ↦ ?_⟩
    obtain ⟨n, hn, hkn, ⟨ξ, -, h₁, h₂⟩, hf⟩ := hall e he
    obtain rfl := (hd.pair_iff hb (hwm hn)).mp h₁
    exact ⟨n, hn, hkn, ⟨t, ht, h₂⟩, levelAt_of_forces hX hd hI hIN hsN hr₀ hW hC hb hm
      (subset_of_mem_finSubsetsIn hbN hL he) hn ht hf⟩
  obtain ⟨p₀, hp₀, h₀⟩ := hX.exists_avoiding hΦ (fun p hp h' ↦ h ⟨p, hp, h'⟩)
  obtain ⟨k', hk', hfree⟩ := exists_free hd hb (hX.subset p₀ hp₀) hk
  obtain ⟨L, p, hp, hpL, hlev⟩ := hinf k' hk'
  obtain ⟨hpP, hL, hpb⟩ := hKp p L hpL
  obtain ⟨t, ht, h₁, h₂, h₃⟩ := exists_forces_finite hX hd hI hC hb hm hL hlev hi hp₀ hp
    (A := powersetIn N (ZFSet.prod (aleph1In N) ZFSet.omega))
    (A' := powersetIn N (ZFSet.prod (aleph1In N) (aleph1In N)))
    fun n hn hkn j ↦ ⟨(hfree n hn hkn).2 j, hpb n hn j⟩
  refine (h₀ t ht (pair_mem_cohenLe.mpr ⟨ht, hX.subset _ hp₀, h₁⟩)
    ⟨p, hpP, L, hL, hpL, h₂, fun e he ↦ ?_⟩).elim
  obtain ⟨n, hn, hkn, hbit, hf⟩ := h₃ e he
  exact ⟨n, hn, (hfree n hn hkn).1,
    ⟨_, hd.place_mem hb (hwm hn), (hd.pair_iff hb (hwm hn)).mpr rfl, hbit⟩, hf⟩

end TopologyByExample.Forcing.EfimovTree
