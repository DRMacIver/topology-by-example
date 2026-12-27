/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Iterate
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# The Laver property for functions which are bounded somewhere

By the Laver property, a function of the larger model whose values are bounded by a function `r` of
the smaller model is captured by a sequence of small finite sets of the smaller model. The function
need not be bounded by `r` everywhere: the sequence captures its values at the places where it is.
In a countable support iteration of proper posets with the Laver property this holds between any
two stages, and one function of the ground model bounds the sizes of the finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing

section Slalom

variable {L V W : Set ZFSet.{u}} [TransitiveModel L] [TransitiveModel V] [TransitiveModel W]

/-- There is a function `n ↦ n + 1` in every transitive model. -/
theorem exists_width_succ : ∃ γ, Width L (fun n ↦ n + 1) γ :=
  exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
    ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩

/-- Let `W` have the Laver property over `V`, and let `r` be a function of `V`. Every function of
`W` is captured, wherever it is bounded by `r`, by a sequence of `V` whose `n`-th term is a set of
at most `n + 1` numbers not above `r n`. -/
theorem Localizes.exists_slalom_of_width (hVW : V ⊆ W) (h : Localizes L V W) {γ r g : ZFSet.{u}}
    (hγ : Width L (fun n ↦ n + 1) γ) (hr : r ∈ omegaFunsIn V) (hg : g ∈ omegaFunsIn W) :
    ∃ A ∈ V, IsFunction A ∧ dom A = ZFSet.omega ∧ ∀ n ∈ ZFSet.omega,
      apply A n ⊆ insert (apply r n) (apply r n) ∧ HasInjectionIn V (apply A n) (apply γ n) ∧
        (apply g n ⊆ apply r n → apply g n ∈ apply A n) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hωW : ZFSet.omega.{u} ∈ W := omega_mem
  obtain ⟨hrV, hrf⟩ := mem_omegaFunsIn.mp hr
  obtain ⟨hgW, hgf⟩ := mem_omegaFunsIn.mp hg
  have hri := isFunction_of_isFunc hrf
  have hgi := isFunction_of_isFunc hgf
  let F := ZFSet.pairSep (fun n k ↦ ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair n m ∈ r ∧ k ⊆ m)
    ZFSet.omega ZFSet.omega
  have hF : F ∈ V := pairSep_mem (by zfdef) hω hω
  have hFW := hVW hF
  have hFs : F ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  have hrn {n} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n (apply r n) ∈ r :=
    pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hn)
  have hgn {n} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n (apply g n) ∈ g :=
    pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hn)
  have hFi {n k} : ZFSet.pair n k ∈ F ↔ n ∈ ZFSet.omega ∧ k ∈ ZFSet.omega ∧ k ⊆ apply r n := by
    constructor
    · intro h
      obtain ⟨_, hn, _, hk, heq, m, -, hm, hkm⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hn, hk, apply_eq_of_mem hri hm ▸ hkm⟩
    · exact fun ⟨hn, hk, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hn, _, hk, rfl, _,
        apply_mem_codomain hrf hn, hrn hn, h⟩
  let f := ZFSet.pairSep (fun n k ↦ (ZFSet.pair n k ∈ g ∧ ZFSet.pair n k ∈ F) ∨
    (k = ∅ ∧ ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair n y ∈ g → ZFSet.pair n y ∉ F))
    ZFSet.omega ZFSet.omega
  have hf : f ∈ W := by
    have he := empty_mem W
    exact pairSep_mem (by zfdef) hωW hωW
  have hfi {n k} : ZFSet.pair n k ∈ f ↔ n ∈ ZFSet.omega ∧ k ∈ ZFSet.omega ∧
      ((ZFSet.pair n k ∈ g ∧ ZFSet.pair n k ∈ F) ∨
        (k = ∅ ∧ ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair n y ∈ g → ZFSet.pair n y ∉ F)) := by
    constructor
    · intro h
      obtain ⟨_, hn, _, hk, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hn, hk, h⟩
    · exact fun ⟨hn, hk, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hn, _, hk, rfl, h⟩
  have hff : ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    by_cases hc : ZFSet.pair n (apply g n) ∈ F
    · refine ⟨_, hfi.mpr ⟨hn, apply_mem_codomain hgf hn, .inl ⟨hgn hn, hc⟩⟩, fun y hy ↦ ?_⟩
      obtain ⟨-, -, h | h⟩ := hfi.mp hy
      · exact (apply_eq_of_mem hgi h.1).symm
      · exact (h.2 _ (apply_mem_codomain hgf hn) (hgn hn) hc).elim
    · refine ⟨∅, hfi.mpr ⟨hn, ZFSet.omega_zero, .inr ⟨rfl, fun y _ hy ↦ ?_⟩⟩, fun y hy ↦ ?_⟩
      · exact apply_eq_of_mem hgi hy ▸ hc
      obtain ⟨-, -, h | h⟩ := hfi.mp hy
      · exact (hc (apply_eq_of_mem hgi h.1 ▸ h.2)).elim
      · exact h.1
  have hfF : f ⊆ F := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    obtain ⟨-, -, h | ⟨rfl, -⟩⟩ := hfi.mp hz
    exacts [h.2, hFi.mpr ⟨hn, hy, ZFSet.empty_subset _⟩]
  obtain ⟨S, hS, hfS⟩ := h _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ by omega⟩) (fun n ↦ by omega) _
    omega_mem F hF hFs (fun n ↦ by
      obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hrf (zfNat_mem_omega n))
      refine ((Set.finite_le_nat m).image zfNat).subset fun k hk ↦ ?_
      obtain ⟨-, hk, hkm⟩ := hFi.mp hk
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨k, zfNat_subset_iff.mp (hm ▸ hkm), rfl⟩) f hf hff hfF
  have hSm := hS.mem
  have hPw : TransitiveModel.powersetIn V ZFSet.omega.{u} ∈ V := powersetIn_mem hω
  let sl (n : ZFSet.{u}) := ZFSet.sep (fun k ↦ ZFSet.pair n k ∈ S ∧ ZFSet.pair n k ∈ F) ZFSet.omega
  have hsl {n} (hn : n ∈ ZFSet.omega.{u}) : sl n ∈ TransitiveModel.powersetIn V ZFSet.omega := by
    have hnV := TransitiveModel.trans hω hn
    exact (mem_powersetIn hω).mpr ⟨sep_mem_of_definable (by zfdef) hω, ZFSet.sep_subset⟩
  let A := ZFSet.pairSep (fun n y ↦ ∀ k ∈ ZFSet.omega.{u}, k ∈ y ↔
    (ZFSet.pair n k ∈ S ∧ ZFSet.pair n k ∈ F)) ZFSet.omega
    (TransitiveModel.powersetIn V ZFSet.omega)
  have hAi {n y} : ZFSet.pair n y ∈ A ↔ n ∈ ZFSet.omega ∧ y = sl n := by
    constructor
    · intro h
      obtain ⟨_, hn, _, hy, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      have hyω := ((mem_powersetIn hω).mp hy).2
      exact ⟨hn, ZFSet.ext fun k ↦ ⟨fun hk ↦ ZFSet.mem_sep.mpr ⟨hyω hk, (h k (hyω hk)).mp hk⟩,
        fun hk ↦ (h k (ZFSet.mem_sep.mp hk).1).mpr (ZFSet.mem_sep.mp hk).2⟩⟩
    · rintro ⟨hn, rfl⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hn, _, hsl hn, rfl, fun k hk ↦
        ZFSet.mem_sep.trans (and_iff_right hk)⟩
  have hAf : ZFSet.IsFunc ZFSet.omega (TransitiveModel.powersetIn V ZFSet.omega) A := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨_, hAi.mpr ⟨hn, rfl⟩, fun y hy ↦ (hAi.mp hy).2⟩⟩
    obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  refine ⟨A, pairSep_mem (by zfdef) hω hPw, isFunction_of_isFunc hAf, dom_eq_of_isFunc hAf,
    fun n hn ↦ ?_⟩
  have hAn : apply A n = sl n := apply_eq_of_mem (isFunction_of_isFunc hAf) (hAi.mpr ⟨hn, rfl⟩)
  rw [hAn]
  refine ⟨fun k hk ↦ ?_, ?_, fun h ↦ ?_⟩
  · obtain ⟨-, hk, hkr⟩ := hFi.mp (ZFSet.mem_sep.mp hk).2.2
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hrf hn)
    rw [hm] at hkr ⊢
    exact (zfNat_mem_iff (n := m + 1)).mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hkr))
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [apply_eq_of_mem (isFunction_of_isFunc hγ.func) (hγ.val n)]
    refine (hasInjectionIn_iff_size (TransitiveModel.trans hPw (hsl hn))
      (TransitiveModel.trans hω (zfNat_mem_omega _))
      (size_zfNat _ ▸ ENat.natCast_ne_top _)).mpr ?_
    rw [size_zfNat]
    exact (Set.encard_le_encard fun k hk ↦ (ZFSet.mem_sep.mp hk).2.1).trans (hS.bound n)
  · have hF' := hFi.mpr ⟨hn, apply_mem_codomain hgf hn, h⟩
    exact ZFSet.mem_sep.mpr ⟨apply_mem_codomain hgf hn, hfS (hfi.mpr ⟨hn,
      apply_mem_codomain hgf hn, .inl ⟨hgn hn, hF'⟩⟩), hF'⟩

/-- The Laver property in terms of functions whose values are finite sets. -/
theorem Localizes.exists_slalom (hVW : V ⊆ W) (h : Localizes L V W) :
    ∃ w ∈ omegaFunsIn L, ∀ r ∈ omegaFunsIn V, ∀ g ∈ omegaFunsIn W,
      ∃ A ∈ V, IsFunction A ∧ dom A = ZFSet.omega ∧ ∀ n ∈ ZFSet.omega,
        apply A n ⊆ insert (apply r n) (apply r n) ∧ HasInjectionIn V (apply A n) (apply w n) ∧
          (apply g n ⊆ apply r n → apply g n ∈ apply A n) :=
  let ⟨γ, hγ⟩ := exists_width_succ (L := L)
  ⟨γ, mem_omegaFunsIn.mpr ⟨hγ.mem, hγ.func⟩, fun _ hr _ hg ↦
    h.exists_slalom_of_width hVW hγ hr hg⟩

end Slalom

/-- **Bounded functions in iterations.** Consider a proper countable support iteration whose
iterands have the Laver property. There is a function `w` of the ground model such that, for all
stages `d ⊆ β` and each function `r` of the extension at stage `d`, every function of the extension
at stage `β` is captured, wherever it is bounded by `r`, by a sequence of finite sets in the
extension at stage `d` whose `n`-th term consists of at most `w n` numbers not above `r n`. -/
theorem laver_iteration_slaloms {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
    (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      HasLaverProperty ((csIterStageQ M S hγ).eval hK)) :
    ∃ w ∈ omegaFunsIn M.carrier, ∀ β (hβ : β ∈ insert κ κ) d (hd : d ∈ insert κ κ) (hdb : d ⊆ β)
      K (hK : IsGeneric (P S hβ) K),
      let V := (M.extend _ (csIter_generic_restrict S hd hβ hdb hK)).carrier
      ∀ r ∈ omegaFunsIn V, ∀ g ∈ omegaFunsIn (M.extend _ hK).carrier,
        ∃ A ∈ V, IsFunction A ∧ dom A = ZFSet.omega ∧ ∀ n ∈ ZFSet.omega,
          apply A n ⊆ insert (apply r n) (apply r n) ∧ HasInjectionIn V (apply A n) (apply w n) ∧
            (apply g n ⊆ apply r n → apply g n ∈ apply A n) :=
  let ⟨γ, hγ⟩ := exists_width_succ (L := M.carrier)
  ⟨γ, mem_omegaFunsIn.mpr ⟨hγ.mem, hγ.func⟩, fun β hβ d hd hdb K hK _ hr _ hg ↦
    (laver_iteration hprop hS β hβ d hd hdb K hK).exists_slalom_of_width
      (restrict_extension_subset hdb hK) hγ hr hg⟩

end TopologyByExample.Forcing.ProperPreservation
