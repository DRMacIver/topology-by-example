/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Step
public import TopologyByExample.Forcing.AlphaModels.StemFair
import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Avoiding an ideal keeps fair sequences

The poset which avoids the ideal given by a sequence of sets of natural numbers and a relation has
conditions with finite sequences of natural numbers as stems. An infinite set which is not caught by
the ideal has finite intersection with each small set. Hence the poset keeps fair sequences
(`IsCopy.keepsFair`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Avoid

open TransitiveModel PartitionTight Hechler RandomGuess Encodable CreatureQSet SummableLaver
open MeasuredQSet Filling

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R O B S e X : ZFSet.{u}}

/-- The relation between finite sequences in the model and the codes of lists. -/
private theorem exists_codes : ∃ κ ∈ N, ∀ (l : List ℕ) (n : ℕ),
    ZFSet.pair (node.{u} l) (zfNat n) ∈ κ ↔ n = encode l := by
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : FS.{u} ∈ N := FS_mem
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := N) Primrec₂.natPair
  let T : Set ℕ := {n | ∃ a : List ℕ × ℕ × ℕ, n = encode a ∧ a.1[a.2.1]? = some a.2.2}
  let V : Set ℕ := {n | ∃ l : List ℕ, n = encode l}
  have hT : natSet T ∈ N := by
    have : Ar (reals N) fun n : ℕ ↦ ∃ a : List ℕ × ℕ × ℕ, n = encode a ∧
        a.1[a.2.1]? = some a.2.2 := by arith h𝒩
    have h' : T ∈ reals N := by simpa [Ar, T] using this
    exact h'
  have hV : natSet V ∈ N := by
    have : Ar (reals N) fun n : ℕ ↦ ∃ l : List ℕ, n = encode l := by arith h𝒩
    have h' : V ∈ reals N := by simpa [Ar, V] using this
    exact h'
  have hTi (l : List ℕ) (i v : ℕ) :
      Nat.pair (encode l) (Nat.pair i v) ∈ T ↔ l[i]? = some v := by
    constructor
    · rintro ⟨⟨l', i', v'⟩, he, h⟩
      obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.mp (show Nat.pair (encode l) (Nat.pair i v) =
        Nat.pair (encode l') (Nat.pair i' v') from he)
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp h2
      obtain rfl := encode_injective h1
      exact h
    · exact fun h ↦ ⟨(l, i, v), rfl, h⟩
  refine ⟨_, pairSep_mem (P := fun s n ↦ n ∈ natSet V ∧ ∀ i ∈ ZFSet.omega.{u},
    ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair i v ∈ s ↔ ∃ d ∈ ZFSet.omega.{u}, ∃ c ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair i v) d ∈ π ∧ ZFSet.pair (ZFSet.pair n d) c ∈ π ∧ c ∈ natSet T)
    (by zfdef) hFS hw, fun l n ↦ ?_⟩
  have key (l' : List ℕ) (i v : ℕ) : (∃ d ∈ ZFSet.omega.{u}, ∃ c ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair (zfNat i) (zfNat v)) d ∈ π ∧
        ZFSet.pair (ZFSet.pair (zfNat (encode l')) d) c ∈ π ∧ c ∈ natSet T) ↔
          l'[i]? = some v := by
    rw [← hTi]
    constructor
    · rintro ⟨d, hd, c, hc, h1, h2, h3⟩
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      obtain rfl := (hpi _ _ _).mp h1
      obtain rfl := (hpi _ _ _).mp h2
      exact zfNat_mem_natSet.mp h3
    · exact fun h ↦ ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, (hpi _ _ _).mpr rfl,
        (hpi _ _ _).mpr rfl, zfNat_mem_natSet.mpr h⟩
  rw [pair_mem_pairSep]
  constructor
  · rintro ⟨-, -, hn, h⟩
    obtain ⟨l', rfl⟩ := zfNat_mem_natSet.mp hn
    congr 1
    refine node_injective.{u} (subset_antisymm ?_ ?_)
    · refine (seq_subset_iff (node_mem l')).mpr fun i v hv ↦ ?_
      exact (h _ (zfNat_mem_omega i) _ (zfNat_mem_omega v)).mpr
        ((key l' i v).mpr (pair_mem_node.mp hv))
    · refine (seq_subset_iff (node_mem l)).mpr fun i v hv ↦ ?_
      exact pair_mem_node.mpr ((key l' i v).mp
        ((h _ (zfNat_mem_omega i) _ (zfNat_mem_omega v)).mp hv))
  · rintro rfl
    refine ⟨node_mem l, zfNat_mem_omega _, zfNat_mem_natSet.mpr ⟨l, rfl⟩, fun i hi v hv ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    exact pair_mem_node.trans (key l i v).symm

/-- Each infinite subset in the model is caught by the ideal. -/
private def Sm (N : Set ZFSet.{u}) (B S : ZFSet.{u}) (P : Set ℕ) : Prop :=
  ∀ D ∈ N, D ⊆ ZFSet.omega.{u} → Often (· ∈ D) → (∀ k ∈ D, k ∈ natSet P) → Caught B S D

private theorem sm_mem (hB : B ∈ N) (hS : S ∈ N) {T : Set ℕ} (hT : T ∈ reals N) :
    {n | Sm N B S {i | Nat.pair n i ∈ T}} ∈ reals N := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hpw := powersetIn_mem hw
  have hT' : natSet T ∈ N := hT
  have hr : ran S ∈ N := ran_mem hS
  have h0 : zfNat.{u} 0 ∈ N := TransitiveModel.trans hw (zfNat_mem_omega 0)
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := N) Primrec₂.natPair
  refine mem_reals (P := fun n ↦ ∀ D ∈ powersetIn N ZFSet.omega.{u},
    (∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ j ∈ D) →
    (∀ k ∈ D, ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n k) c ∈ π ∧ c ∈ natSet T) →
    ∃ ξ ∈ ran S, ZFSet.pair (zfNat 0) ξ ∈ S ∧ ∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
      m ∈ j ∧ j ∈ D ∧ ZFSet.pair ξ j ∈ B) (by zfdef) fun n ↦ ?_
  refine Iff.trans ?_ (show Sm N B S {i | Nat.pair n i ∈ T} ↔ _ from Iff.rfl)
  have hk {D : ZFSet.{u}} (hD : D ⊆ ZFSet.omega) : (∀ k ∈ D, ∃ c ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair (zfNat n) k) c ∈ π ∧ c ∈ natSet T) ↔
        ∀ k ∈ D, k ∈ natSet {i | Nat.pair n i ∈ T} := by
    refine forall₂_congr fun k hk ↦ ?_
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hD hk)
    rw [zfNat_mem_natSet]
    constructor
    · rintro ⟨c, hc, h1, h2⟩
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      obtain rfl := (hpi _ _ _).mp h1
      exact (zfNat_mem_natSet.mp h2 : Nat.pair n k ∈ T)
    · exact fun h ↦ ⟨_, zfNat_mem_omega _, (hpi _ _ _).mpr rfl, zfNat_mem_natSet.mpr h⟩
  constructor
  · intro h D hD hDw ho h'
    exact h D ((mem_powersetIn hw).mpr ⟨hD, hDw⟩) ho ((hk hDw).mpr h')
  · intro h D hD ho h'
    obtain ⟨hD, hDw⟩ := (mem_powersetIn hw).mp hD
    exact h D hD hDw ho ((hk hDw).mp h')

/-- The copy of the poset has stems, and the sets without uncaught infinite subsets can be
avoided. -/
private theorem IsCopy.stems (h : IsCopy (small N B S) R O e) (hB : B ∈ N) (hS : S ∈ N)
    (hO : O ∈ N) (hR : R ∈ N) (he : e ∈ N) (hRO : R ⊆ ZFSet.prod O O) :
    ∃ st, Stems N R O st (Sm N B S) := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : FS.{u} ∈ N := FS_mem
  have hF := small_mem hB hS
  set F := small N B S with hFd
  obtain ⟨κ, hκ, hκi⟩ := exists_codes (N := N)
  let st := ZFSet.pairSep (fun ξ n ↦ ∃ s ∈ FS.{u}, ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧
    ZFSet.pair s n ∈ κ) O ZFSet.omega
  have hst : st ∈ N := pairSep_mem (by zfdef) hO hw
  have hsti {ξ : ZFSet.{u}} (hξ : ξ ∈ O) {l : List ℕ} : ZFSet.pair ξ (zfNat (encode l)) ∈ st ↔
      ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair (node l) φ) ∈ e := by
    rw [pair_mem_pairSep]
    constructor
    · rintro ⟨-, -, s, hs, φ, hφ, h1, h2⟩
      obtain ⟨l', rfl⟩ := exists_node hs
      obtain rfl := encode_injective ((hκi _ _).mp h2)
      exact ⟨φ, hφ, h1⟩
    · rintro ⟨φ, hφ, h1⟩
      exact ⟨hξ, zfNat_mem_omega _, _, node_mem l, φ, hφ, h1, (hκi _ _).mpr rfl⟩
  have hle {l l' : List ℕ} {ξ η φ ψ : ZFSet.{u}} (hξ : ξ ∈ O) (hη : η ∈ O) (hφ : φ ∈ F)
      (hψ : ψ ∈ F) (h1 : ZFSet.pair ξ (ZFSet.pair (node l) φ) ∈ e)
      (h2 : ZFSet.pair η (ZFSet.pair (node l') ψ) ∈ e) :=
    h.le_iff ξ hξ η hη _ (node_mem l) _ (node_mem l') φ hφ ψ hψ h1 h2
  refine ⟨st, hst, hR, hO, hRO, fun ξ η ζ h1 h2 ↦ ?_, fun ξ hξ ↦ h.refl hξ, fun ξ hξ ↦ ?_,
    fun ξ hξ η hη v h1 h2 ↦ ?_, fun D _ _ ho hk ↦ ?_, fun T hT ↦ sm_mem hB hS hT,
    fun P hP hsm ↦ ?_, fun T hT hsm s ↦ ?_⟩
  · have h3 := ZFSet.pair_mem_prod.mp (hRO h1)
    exact h.trans h3.1 h3.2 (ZFSet.pair_mem_prod.mp (hRO h2)).2 h1 h2
  · obtain ⟨s, hs, φ, hφ, hc⟩ := h.total ξ hξ
    obtain ⟨l, rfl⟩ := exists_node hs
    exact ⟨l, (hsti hξ).mpr ⟨φ, hφ, hc⟩⟩
  · obtain ⟨φ, hφ, h1⟩ := (hsti hξ).mp h1
    obtain ⟨ψ, hψ, h2⟩ := (hsti hη).mp h2
    have hu := union_small hφ hψ
    obtain ⟨ζ, hζ, hc⟩ := h.surj _ (node_mem v) _ hu
    exact ⟨ζ, (hle hζ hξ hu hφ hc h1).mpr (.of_subset fun z hz ↦ ZFSet.mem_union.mpr (.inl hz)),
      (hle hζ hη hu hψ hc h2).mpr (.of_subset fun z hz ↦ ZFSet.mem_union.mpr (.inr hz)),
      (hsti hζ).mpr ⟨_, hu, hc⟩⟩
  · obtain ⟨k, -, -, hkD⟩ := ho ∅ ZFSet.omega_zero
    obtain ⟨-, n, hn, -⟩ := ZFSet.mem_sep.mp (hk k hkD)
    exact hn.elim
  · unfold Sm at hsm
    push Not at hsm
    obtain ⟨D, hD, hDw, ho, hDP, hc⟩ := hsm
    obtain ⟨D, rfl⟩ := exists_natSet hDw
    refine ⟨D, hD, fun i hi ↦ zfNat_mem_natSet.mp (hDP _ (zfNat_mem_natSet.mpr hi)),
      Set.infinite_of_not_bddAbove ?_, fun v ξ hξ hv ↦ ?_⟩
    · rintro ⟨n, hn⟩
      obtain ⟨j, hj, hnj, hjD⟩ := ho _ (zfNat_mem_omega n)
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact absurd (hn (zfNat_mem_natSet.mp hjD)) (not_le.mpr (zfNat_mem_iff.mp hnj))
    · obtain ⟨φ, hφ, hv⟩ := (hsti hξ).mp hv
      obtain ⟨c, hcw, hc⟩ := not_often (not_often_of_not_caught hD hDw hc hφ (node_mem v))
      obtain ⟨W, rfl⟩ := mem_omega_iff.mp hcw
      refine ⟨W, fun i hi hWi ↦ ?_⟩
      have hi' : ZFSet.pair (node v) (zfNat i) ∉ φ := fun h' ↦ absurd hWi (not_le.mpr
        (zfNat_mem_iff.mp (hc _ (zfNat_mem_omega i) ⟨zfNat_mem_natSet.mpr hi, h'⟩)))
      obtain ⟨η, hη, hc'⟩ := h.surj _ (node_mem (v ++ [i])) φ hφ
      refine ⟨η, (hle hη hξ hφ hφ hc' hv).mpr ?_, (hsti hη).mpr ⟨φ, hφ, hc'⟩⟩
      rw [node_concat]
      exact .step (node_mem v) (zfNat_mem_omega i) hi'
  · obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := N) Primrec₂.natPair
    have hT' : natSet T ∈ N := hT
    let φ := ZFSet.pairSep (fun s k ↦ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair s n ∈ κ ∧
      ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n k) c ∈ π ∧ c ∈ natSet T) FS ZFSet.omega
    have hφN : φ ∈ N := pairSep_mem (by zfdef) hFS hw
    have hφi (l : List ℕ) (k : ℕ) : ZFSet.pair (node l) (zfNat k) ∈ φ ↔
        Nat.pair (encode l) k ∈ T := by
      rw [pair_mem_pairSep]
      constructor
      · rintro ⟨-, -, n, hn, h1, c, hc, h2, h3⟩
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
        obtain rfl := (hκi _ _).mp h1
        obtain rfl := (hpi _ _ _).mp h2
        exact zfNat_mem_natSet.mp h3
      · exact fun h ↦ ⟨node_mem l, zfNat_mem_omega k, _, zfNat_mem_omega _, (hκi _ _).mpr rfl, _,
          zfNat_mem_omega _, (hpi _ _ _).mpr rfl, zfNat_mem_natSet.mpr h⟩
    have hφ : φ ∈ F := by
      refine mem_small.mpr ⟨hφN, pairSep_subset, fun u hu D hD hDw ho hk ↦ ?_⟩
      obtain ⟨l, rfl⟩ := exists_node hu
      refine hsm l D hD hDw ho fun k hkD ↦ ?_
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hDw hkD)
      exact zfNat_mem_natSet.mpr ((hφi l k).mp (hk _ hkD))
    obtain ⟨ξ, hξ, hc⟩ := h.surj _ (node_mem s) φ hφ
    refine ⟨ξ, hξ, (hsti hξ).mpr ⟨φ, hφ, hc⟩, fun η hη t ht ↦ ?_⟩
    have hηO := (ZFSet.pair_mem_prod.mp (hRO hη)).1
    obtain ⟨ψ, hψ, ht⟩ := (hsti hηO).mp ht
    obtain ⟨h1, -, h2⟩ := (hle hηO hξ hψ hφ ht hc).mp hη
    refine ⟨node_subset_iff.mp h1, fun u k hu hk hT ↦ ?_⟩
    exact h2 _ (node_mem u) _ (zfNat_mem_omega k) (node_subset_iff.mpr hu)
      (node_concat u k ▸ node_subset_iff.mpr hk) ((hφi u k).mpr hT)

/-- The poset which avoids an ideal keeps fair sequences. -/
theorem IsCopy.keepsFair (h : IsCopy (small N B S) R O e) (hB : B ∈ N) (hS : S ∈ N)
    (hO : O ∈ N) (hR : R ∈ N) (he : e ∈ N) (hRO : R ⊆ ZFSet.prod O O) (hX : X ∈ N)
    (hf : Fair N X (aleph1In N)) : KeepsFair N X R :=
  let ⟨_, hs⟩ := h.stems hB hS hO hR he hRO
  hs.keepsFair hX hf

end TopologyByExample.Forcing.Avoid
