/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Combinatorics.ClubIntersections
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Increasing dominating sequences of functions

* `Scale.exists_above`: countably many functions from `ω` to `ω` have a function eventually strictly
  above all of them.
* `Scale.exists_increasing_above`: a sequence of functions has an increasing sequence of functions
  above it, if few functions always have a common upper bound.
* `Scale.exists_scale`: under the continuum hypothesis there is a sequence of functions of length
  `ω₁` which increases modulo finite sets and dominates every function.
* `EventuallyLe.trans_of`: eventual domination is transitive.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Eventual domination is transitive on functions from `ω` to `ω`. -/
theorem EventuallyLe.trans_of {f g h : ZFSet.{u}} (h1 : EventuallyLe f g)
    (h2 : EventuallyLe g h) : EventuallyLe f h := by
  obtain ⟨a, ha, ha'⟩ := h1
  obtain ⟨b, hb, hb'⟩ := h2
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  exact ⟨_, zfNat_mem_omega (max a b), fun n hn hle x hx ↦
    hb' n hn (fun _ h ↦ hle (zfNat_subset_iff.mpr (le_max_right a b) h))
      (ha' n hn (fun _ h ↦ hle (zfNat_subset_iff.mpr (le_max_left a b) h)) hx)⟩

namespace Scale

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- A function eventually strictly above countably many functions. -/
theorem exists_above {I W : ZFSet.{u}} (hI : I ∈ N) (hc : IsCountableIn N I) (hW : W ∈ N)
    (h : ∀ i ∈ I, ∀ n ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
      ZFSet.pair i (ZFSet.pair n b) ∈ W → b = a) :
    ∃ g ∈ omegaFunsIn N, ∀ i ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n →
      ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair i (ZFSet.pair n a) ∈ W → ∀ b ∈ ZFSet.omega.{u},
        ZFSet.pair n b ∈ g → a ∈ b := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨e, he, hei⟩ := hc
  have hb (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega.{u}) (j : ℕ) : ∃ v ∈ ZFSet.omega.{u},
      ∀ k ∈ zfNat j, ∀ i ∈ I, ZFSet.pair i k ∈ e → ∀ a ∈ ZFSet.omega.{u},
        ZFSet.pair i (ZFSet.pair n a) ∈ W → a ∈ v := by
    induction j with
    | zero => exact ⟨∅, ZFSet.omega_zero, fun k hk ↦ (ZFSet.notMem_empty k hk).elim⟩
    | succ j ih =>
      obtain ⟨v, hv, hvs⟩ := ih
      by_cases hj : ∃ i ∈ I, ZFSet.pair i (zfNat j) ∈ e
      · obtain ⟨i, hi, hij⟩ := hj
        obtain ⟨a, ha, haW⟩ := h i hi n hn
        obtain ⟨x, rfl⟩ := mem_omega_iff.mp hv
        obtain ⟨y, rfl⟩ := mem_omega_iff.mp ha
        refine ⟨zfNat (max x (y + 1)), zfNat_mem_omega _, fun k hk i' hi' hik b hb hbW ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
        · obtain rfl := hei.2 i hi i' hi' _ (zfNat_mem_omega j) hij hik
          rw [haW b hb hbW]
          exact zfNat_mem_iff.mpr (by omega)
        · exact zfNat_subset_iff.mpr (le_max_left _ _) (hvs k hk i' hi' hik b hb hbW)
      · refine ⟨v, hv, fun k hk i' hi' hik ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
        · exact (hj ⟨i', hi', hik⟩).elim
        · exact hvs k hk i' hi' hik
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := ZFSet.omega)
    (P := fun n v ↦ ∀ k ∈ n, ∀ i ∈ I, ZFSet.pair i k ∈ e → ∀ a ∈ ZFSet.omega.{u},
        ZFSet.pair i (ZFSet.pair n a) ∈ W → a ∈ v) hω hω (by
      unfold Definable2
      zfdef) fun n hn ↦ by
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
        exact hb _ hn j
  refine ⟨g, (mem_funsIn hω hω).mpr ⟨hg, hgf⟩, fun i hi ↦ ?_⟩
  obtain ⟨k, hk, -⟩ := hei.1.2 i hi
  have hkω := (ZFSet.pair_mem_prod.mp (hei.1.1 hk)).2
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hkω
  refine ⟨zfNat (j + 1), zfNat_mem_omega _, fun n hn hjn a ha haW b _ hnb ↦ ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hnb]
  exact hgs n hn _ (hjn (zfNat_mem_iff.mpr (Nat.lt_succ_self j))) i hi hk a ha haW

/-- `h` is eventually strictly above `g`. -/
@[expose] def Below (g h : ZFSet.{u}) : Prop :=
  ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n → ∀ a ∈ ZFSet.omega.{u},
    ZFSet.pair n a ∈ g → ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ h → a ∈ b

/-- Countably many functions have a function eventually strictly above all of them. -/
theorem exists_below_of_isCountableIn {I t : ZFSet.{u}} (hI : I ∈ N) (hc : IsCountableIn N I)
    (ht : t ∈ N) (htf : ZFSet.IsFunc I (omegaFunsIn N) t) :
    ∃ h ∈ omegaFunsIn N, ∀ ξ ∈ I, Below (apply t ξ) h := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hF : omegaFunsIn N ∈ N := funsIn_mem hω hω
  have hfn {ξ : ZFSet.{u}} (hξ : ξ ∈ I) : ZFSet.IsFunc ZFSet.omega ZFSet.omega (apply t ξ) :=
    ((mem_funsIn hω hω).mp (apply_mem_codomain htf hξ)).2
  let W := ZFSet.sep (fun x ↦ ∃ ξ ∈ I, ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    x = ZFSet.pair ξ (ZFSet.pair n a) ∧ ∃ g ∈ omegaFunsIn N, ZFSet.pair ξ g ∈ t ∧
      ZFSet.pair n a ∈ g) (ZFSet.prod I (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hW : W ∈ N := sep_mem_of_definable (by zfdef) (prod_mem hI (prod_mem hω hω))
  have hWm {ξ n a : ZFSet.{u}} (hξ : ξ ∈ I) :
      ZFSet.pair ξ (ZFSet.pair n a) ∈ W ↔ ZFSet.pair n a ∈ apply t ξ := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨-, ξ', -, n', -, a', -, he, g, -, hg, h⟩
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      rwa [he', apply_eq_of_mem (isFunction_of_isFunc htf) hg]
    · have hna := (hfn hξ).1 h
      obtain ⟨hn, ha⟩ := ZFSet.pair_mem_prod.mp hna
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hna⟩, ξ, hξ, n, hn, a, ha, rfl, _,
        apply_mem_codomain htf hξ, pair_apply_mem (isFunction_of_isFunc htf)
          ((dom_eq_of_isFunc htf).symm ▸ hξ), h⟩
  obtain ⟨h, hh, hhW⟩ := exists_above hI hc hW fun ξ hξ n hn ↦
    ⟨_, apply_mem_codomain (hfn hξ) hn, fun b _ hb ↦
      (apply_eq_of_mem (isFunction_of_isFunc (hfn hξ)) ((hWm hξ).mp hb)).symm⟩
  refine ⟨h, hh, fun ξ hξ ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := hhW ξ hξ
  exact ⟨m, hm, fun n hn hmn a ha hna ↦ h n hn hmn a ha ((hWm hξ).mpr hna)⟩

/-- **Increasing sequences by recursion.** Suppose that for each `η < κ` and each sequence of
functions with the index set `η + 1` some function with the property `Φ` is eventually strictly
above all of them. Then each sequence `f` of functions of length `κ` has an increasing sequence of
functions with the property `Φ` which are eventually strictly above the members of `f` with the same
index. -/
theorem exists_increasing_above {κ f : ZFSet.{u}} {Φ : ZFSet.{u} → Prop} (hκ : κ ∈ N)
    (ho : κ.IsOrdinal) (h0 : ∅ ∈ κ) (hf : f ∈ N) (hff : ZFSet.IsFunc κ (omegaFunsIn N) f)
    (hΦ : Definable1 N Φ) (hb : ∀ η ∈ κ, ∀ t ∈ N, ZFSet.IsFunc (insert η η) (omegaFunsIn N) t →
      ∃ h ∈ omegaFunsIn N, Φ h ∧ ∀ ξ ∈ insert η η, Below (apply t ξ) h) :
    ∃ T ∈ N, ZFSet.IsFunc κ (omegaFunsIn N) T ∧
      (∀ η ∈ κ, ∀ ξ ∈ η, Below (apply T ξ) (apply T η)) ∧
      ∀ η ∈ κ, Below (apply f η) (apply T η) ∧ Φ (apply T η) := by
  have hF : omegaFunsIn N ∈ N := funsIn_mem omega_mem omega_mem
  have hval {F I ξ : ZFSet.{u}} (hFf : ZFSet.IsFunc I (omegaFunsIn N) F) (hξ : ξ ∈ I) :
      ZFSet.pair ξ (apply F ξ) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hξ)
  have hB : Definable2 N Below := by
    unfold Below
    zfdef
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable (R := fun η r h ↦ Φ h ∧
    (∀ ξ ∈ η, ∀ g ∈ omegaFunsIn N, ZFSet.pair ξ g ∈ r → Below g h) ∧
      ∀ g ∈ omegaFunsIn N, ZFSet.pair η g ∈ f → Below g h) hκ ho hF (apply_mem_codomain hff h0)
    (by unfold Definable3; zfdef [hΦ, hB])
  have key (η : ZFSet.{u}) (hη : η ∈ κ) := by
    refine hTs η hη ?_
    have hsub : η ⊆ κ := ho.isTransitive _ hη
    have hηN := trans hκ hη
    obtain ⟨t, ht, htf, hts⟩ := exists_selector_of_definable (M := N) (I := insert η η)
      (B := omegaFunsIn N) (P := fun ξ g ↦ (ξ ∈ η ∧ ZFSet.pair ξ g ∈ T) ∨
        (ξ = η ∧ ZFSet.pair ξ g ∈ f)) (insert_mem hηN hηN) hF (by
          unfold Definable2
          zfdef) fun ξ hξ ↦ by
        rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
        · exact ⟨_, apply_mem_codomain hff hη, .inr ⟨rfl, hval hff hη⟩⟩
        · exact ⟨_, apply_mem_codomain hTf (hsub hξ), .inl ⟨hξ, hval hTf (hsub hξ)⟩⟩
    obtain ⟨h, hh, hΦh, hth⟩ := hb η hη t ht htf
    refine ⟨h, hh, hΦh, fun ξ hξ g _ hg ↦ ?_, fun g _ hg ↦ ?_⟩
    · have hξ' := ZFSet.mem_insert_of_mem η hξ
      rcases hts ξ hξ' with ⟨-, h1⟩ | ⟨rfl, -⟩
      · exact (isFunction_of_isFunc hTf).2 _ _ _ h1 (mem_restrict.mp hg).1 ▸ hth ξ hξ'
      · exact (ZFSet.mem_irrefl _ hξ).elim
    · have hη' := ZFSet.mem_insert η η
      rcases hts η hη' with ⟨h1, -⟩ | ⟨-, h1⟩
      · exact (ZFSet.mem_irrefl _ h1).elim
      · exact (isFunction_of_isFunc hff).2 _ _ _ h1 hg ▸ hth η hη'
  refine ⟨T, hT, hTf, fun η hη ξ hξ ↦ ?_, fun η hη ↦
    ⟨(key η hη).2.2 _ (apply_mem_codomain hff hη) (hval hff hη), (key η hη).1⟩⟩
  have hξκ : ξ ∈ κ := ho.isTransitive _ hη hξ
  exact (key η hη).2.1 ξ hξ _ (apply_mem_codomain hTf hξκ)
    (mem_restrict.mpr ⟨hval hTf hξκ, ξ, hξ, _, rfl⟩)

/-- Each sequence of functions of length `ω₁` has an increasing sequence of functions which are
eventually strictly above its members. -/
theorem exists_increasing_above_aleph1 {f : ZFSet.{u}} (hf : f ∈ N)
    (hff : ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) f) : ∃ T ∈ N,
    ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) T ∧
    (∀ η ∈ aleph1In N, ∀ ξ ∈ η, Below (apply T ξ) (apply T η)) ∧
    ∀ η ∈ aleph1In N, Below (apply f η) (apply T η) := by
  have h1 : aleph1In N ∈ N := aleph1In_mem
  obtain ⟨T, hT, hTf, hTi, hTb⟩ := exists_increasing_above (Φ := fun _ ↦ True) h1
    isOrdinal_aleph1In (omega_subset_aleph1In ZFSet.omega_zero) hf hff (by
      unfold Definable1
      zfdef) fun η hη t ht htf ↦ by
        have hη' := succ_mem_aleph1 hη
        obtain ⟨h, hh, hb⟩ := exists_below_of_isCountableIn (trans h1 hη')
          (isCountableIn_of_mem_aleph1In hη') ht htf
        exact ⟨h, hh, trivial, hb⟩
  exact ⟨T, hT, hTf, hTi, fun η hη ↦ (hTb η hη).1⟩

/-- The set of functions from `ω` to `ω` is not empty. -/
theorem exists_mem_omegaFunsIn : ∃ z, z ∈ omegaFunsIn N := by
  have h0 := empty_mem N
  obtain ⟨z, hz, -⟩ := exists_above h0 (isCountableIn_of_subset h0 omega_mem
    (ZFSet.empty_subset _) isCountableIn_omega) h0 fun i hi ↦ (ZFSet.notMem_empty i hi).elim
  exact ⟨z, hz⟩

/-- The continuum hypothesis gives an increasing dominating sequence. -/
theorem exists_scale (hCH : CHIn N) : ∃ T ∈ N,
    ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) T ∧
    (∀ η ∈ aleph1In N, ∀ ξ ∈ η, Below (apply T ξ) (apply T η)) ∧
    ∀ g ∈ omegaFunsIn N, ∃ η ∈ aleph1In N, Below g (apply T η) := by
  obtain ⟨z, hz⟩ := exists_mem_omegaFunsIn (N := N)
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn (funsIn_mem omega_mem omega_mem)
    aleph1In_mem hz (hasInjectionIn_funsIn_omega_omega_of_ch hCH)
  obtain ⟨T, hT, hTf, hTi, hTb⟩ := exists_increasing_above_aleph1 hf hff
  refine ⟨T, hT, hTf, hTi, fun g hg ↦ ?_⟩
  obtain ⟨η, hη, hηg⟩ := hfs g hg
  exact ⟨η, hη, apply_eq_of_mem (isFunction_of_isFunc hff) hηg ▸ hTb η hη⟩

/-- If `g` is eventually strictly below `h`, then the values of `g` are eventually smaller. -/
theorem Below.apply_mem {g h : ZFSet.{u}} (hg : ZFSet.IsFunc ZFSet.omega ZFSet.omega g)
    (hh : ZFSet.IsFunc ZFSet.omega ZFSet.omega h) (hb : Below g h) :
    ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n → apply g n ∈ apply h n := by
  obtain ⟨m, hm, hb⟩ := hb
  exact ⟨m, hm, fun n hn hmn ↦ hb n hn hmn _ (apply_mem_codomain hg hn)
    (pair_apply_mem (isFunction_of_isFunc hg) ((dom_eq_of_isFunc hg).symm ▸ hn)) _
      (apply_mem_codomain hh hn)
        (pair_apply_mem (isFunction_of_isFunc hh) ((dom_eq_of_isFunc hh).symm ▸ hn))⟩

/-- A function eventually strictly below another is eventually below it. -/
theorem Below.eventuallyLe {g h : ZFSet.{u}} (hg : ZFSet.IsFunc ZFSet.omega ZFSet.omega g)
    (hh : ZFSet.IsFunc ZFSet.omega ZFSet.omega h) (hb : Below g h) : EventuallyLe g h := by
  obtain ⟨m, hm, hb⟩ := hb.apply_mem hg hh
  exact ⟨m, hm, fun n hn hmn ↦
    (isOrdinal_omega.mem (apply_mem_codomain hh hn)).isTransitive _ (hb n hn hmn)⟩

/-- If `g` is eventually strictly below `h`, then it is infinitely often strictly below `h`. -/
theorem Below.often {g h : ZFSet.{u}} (hg : ZFSet.IsFunc ZFSet.omega ZFSet.omega g)
    (hh : ZFSet.IsFunc ZFSet.omega ZFSet.omega h) (hb : Below g h) : ∀ m ∈ ZFSet.omega.{u},
    ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ apply g n ∈ apply h n := by
  obtain ⟨k, hk, hb⟩ := hb.apply_mem hg hh
  intro m hm
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
  exact ⟨_, zfNat_mem_omega (max a b), zfNat_subset_iff.mpr (le_max_left a b),
    hb _ (zfNat_mem_omega _) (zfNat_subset_iff.mpr (le_max_right a b))⟩

end Scale

end TopologyByExample.Forcing
