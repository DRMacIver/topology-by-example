/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Slalom
public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Data.Set.Finite.Lattice

/-!
# Nowhere dense sets and the slalom property

Let `W` be an extension of `V` with the slalom property. Every function of `W` on the natural
numbers is dominated by one in `V`, and every closed nowhere dense subset of the Cantor space in `W`
is contained in one coded in `V`.

For the second statement let `T` be a tree in `W` whose body is nowhere dense. A function of `V`
bounds how far a sequence has to be extended to leave `T`. So there is an increasing sequence `a` in
`V` such that each sequence of length `a i` has an extension of length `a (i + 1)` outside `T`. A
slalom captures the sets `T ∩ 2 ^ (a J)`. At `J` it has fewer than `J / 2 + 2` members, so each
sequence of length `a (J / 2)` has an extension of length `a J` which leaves all of them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel BinarySequence

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {f : ZFSet.{u}}

/-! ### Functions on the natural numbers -/

/-- The values of a function of a transitive model on the natural numbers. -/
theorem nat_apply (hf : f ∈ omegaFunsIn V) (n : ℕ) :
    ∃ m : ℕ, apply f (zfNat n) = zfNat m ∧ ZFSet.pair (zfNat n) (zfNat m) ∈ f := by
  have hF := (mem_omegaFunsIn.mp hf).2
  obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hF (zfNat_mem_omega n))
  exact ⟨m, hm, hm ▸ pair_apply_mem (isFunction_of_isFunc hF)
    ((dom_eq_of_isFunc hF).symm ▸ zfNat_mem_omega n)⟩

/-- Every function of an extension with the slalom property is dominated by one of the ground
model. -/
theorem Slalom.dominated (hs : Slalom V W) (hf : f ∈ omegaFunsIn W) :
    ∃ g ∈ omegaFunsIn V, ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨hfW, hfF⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨γ, hγ⟩ : ∃ γ, Width V (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  obtain ⟨S, hS, hfS⟩ := hs _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ by omega⟩) (fun n ↦ by omega) _ hw f
    hfW hfF
  have hSm := hS.mem
  obtain ⟨g, hg, hgF, hgs⟩ := exists_selector_of_definable hw hw
    (P := fun n b ↦ ∀ x ∈ ZFSet.omega, ZFSet.pair n x ∈ S → x ∈ b) (by zfdef) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hfin : (slice S n).Finite := Set.finite_of_encard_le_coe (hS.bound n)
      obtain ⟨b, hb⟩ := (hfin.preimage zfNat_injective.injOn).bddAbove
      refine ⟨_, zfNat_mem_omega (b + 1), fun x hxw hx ↦ ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hxw
      exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hb hx))
  exact ⟨g, mem_omegaFunsIn.mpr ⟨hg, hgF⟩, fun n hn ↦ hgs n hn _ (apply_mem_codomain hfF hn)
    (hfS (pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hn)))⟩

/-- For each function `g` of the model there is a strictly increasing sequence of the model whose
next member exceeds the value of `g` at the present one. -/
theorem exists_fast {g : ZFSet.{u}} (hg : g ∈ omegaFunsIn V) : ∃ s ∈ omegaFunsIn V, ∃ a : ℕ → ℕ,
    (∀ i, ZFSet.pair (zfNat i) (zfNat (a i)) ∈ s) ∧ StrictMono a ∧
      ∀ i, apply g (zfNat (a i)) ∈ zfNat.{u} (a (i + 1)) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨hgV, hgF⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨s, hsV, hsF, -, hstep⟩ := exists_sequence_of_definable hw ZFSet.omega_zero
    (R := fun _ x y ↦ x ∈ y ∧ ∀ z ∈ ZFSet.omega, ZFSet.pair x z ∈ g → z ∈ y) (by zfdef)
    fun _ _ x hx ↦ by
      obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
      obtain ⟨z, hz, hp⟩ := nat_apply hg x
      refine ⟨_, zfNat_mem_omega (max x z + 1), zfNat_mem_iff.mpr (by omega), fun z' _ h ↦ ?_⟩
      obtain rfl := (isFunction_of_isFunc hgF).2 _ _ _ hp h
      exact zfNat_mem_iff.mpr (by omega)
  have hs : s ∈ omegaFunsIn V := mem_omegaFunsIn.mpr ⟨hsV, hsF⟩
  choose a ha hpair using nat_apply hs
  refine ⟨s, hs, a, hpair, strictMono_nat_of_lt_succ fun i ↦ ?_, fun i ↦ ?_⟩
  all_goals
    have h := hstep _ (zfNat_mem_omega i)
    rw [ha, show apply s (insert (zfNat i) (zfNat i)) = zfNat (a (i + 1)) from ha (i + 1)] at h
  · exact zfNat_mem_iff.mp h.1
  · obtain ⟨z, hz, hp⟩ := nat_apply hg (a i)
    exact hz ▸ h.2 _ (zfNat_mem_omega z) hp

/-- There are widths in each model which tend to infinity slowly. -/
theorem exists_slow_width : ∃ (c : ℕ → ℕ) (γ : ZFSet.{u}), Width V c γ ∧ Grows c ∧
    (∀ n, 1 ≤ c n) ∧ ∀ n, n + c (2 * n + 2) ≤ 2 * n + 2 := by
  obtain ⟨γ, hγ⟩ := CreatureQSet.exists_width_of_primrec (V := V)
    (Primrec.nat_iff.mp (Primrec.succ.comp Primrec.nat_div2))
  simp only [Nat.div2_val, Nat.succ_eq_add_one] at hγ
  exact ⟨_, γ, hγ, fun k ↦ ⟨2 * k, fun n hn ↦ by dsimp only; omega⟩,
    fun n ↦ by omega, fun n ↦ by omega⟩

/-! ### Nowhere dense sets -/

/-- A set of finite binary sequences of bounded length belongs to every transitive model. -/
theorem exists_mem_of_bounded {Q : ZFSet.{u} → Prop} {n : ℕ}
    (hQ : ∀ t ∈ rndBinSeqs.{u}, Q t → dom t = zfNat n) :
    ∃ A ∈ powersetIn V rndBinSeqs.{u}, ∀ t ∈ rndBinSeqs.{u}, t ∈ A ↔ Q t := by
  have hsub : {t | t ∈ rndBinSeqs.{u} ∧ Q t} ⊆ {t | t ∈ rndBinSeqs ∧ dom t ⊆ zfNat n} :=
    fun t ht ↦ ⟨ht.1, hQ t ht.1 ht.2 ▸ fun _ h ↦ h⟩
  obtain ⟨A, hA, hAs⟩ := finite_mem (V := V) ((finite_level n).subset hsub)
    fun t ht ↦ TransitiveModel.trans rndBinSeqs_mem ht.1
  exact ⟨A, (mem_powersetIn rndBinSeqs_mem).mpr ⟨hA, fun t ht ↦ ((hAs t).mp ht).1⟩,
    fun t ht ↦ (hAs t).trans (and_iff_right ht)⟩

/-- Each finite binary sequence has extensions of every larger length. -/
theorem exists_level_above {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) {n : ℕ}
    (hn : dom s ⊆ zfNat n) : ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ dom t = zfNat n := by
  obtain ⟨k, hk⟩ := seq_dom hs
  have hkn : k ≤ n := zfNat_subset_iff.mp (hk ▸ hn)
  obtain ⟨f, rfl⟩ := exists_binSeqOfFin_of_mem_rndLevel
    ((mem_rndLevel (zfNat_mem_omega k)).mpr (hk ▸ seq_isFunc hs))
  exact ⟨binSeqOfFin n fun i ↦ if h : i.val < k then f ⟨i, h⟩ else false,
    binSeqOfFin_mem_rndBinSeqs _ _, (binSeqOfFin_subset_iff hkn _ _).mpr fun i ↦ by simp,
    dom_binSeqOfFin _ _⟩

/-- **Nowhere dense sets.** If `W` has the slalom property over `V`, then every closed nowhere
dense set of `W` is contained in one coded in `V`. -/
theorem Slalom.exists_nowhereDense (hVW : V ⊆ W) (hs : Slalom V W) {T : ZFSet.{u}} (hT : T ∈ W)
    (hn : IsNowhereDenseTree T) :
    ∃ T' ∈ V, IsNowhereDenseTree T' ∧ ∀ x, InTreeBody x T → InTreeBody x T' := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hP := powersetIn_mem hB
  have hwW := hVW hw
  have hBW := hVW hB
  let T₀ := ZFSet.sep (fun s ↦ ∀ t ∈ rndBinSeqs.{u}, t ⊆ s → t ∈ T) rndBinSeqs.{u}
  have hT₀ : T₀ ∈ W := sep_mem_of_definable (by zfdef) hBW
  -- a function bounding the lengths of extensions outside the tree
  obtain ⟨h, hh, hhF, hhs⟩ := exists_selector_of_definable hwW hwW
    (P := fun m b ↦ ∀ s ∈ rndBinSeqs.{u}, dom s = m → ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ t ∉ T ∧
      dom t ⊆ b) (by zfdef) fun m hm ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    choose! t ht hst htT using hn.2
    choose! l hl using fun s (hs : s ∈ rndBinSeqs.{u}) ↦ seq_dom (ht s hs)
    obtain ⟨b, hb⟩ := ((finite_level.{u} m).image l).bddAbove
    exact ⟨_, zfNat_mem_omega b, fun s hs hsm ↦ ⟨t s, ht s hs, hst s hs, htT s hs,
      (hl s hs).symm ▸ zfNat_subset_iff.mpr (hb ⟨s, ⟨hs, hsm ▸ fun _ h ↦ h⟩, rfl⟩)⟩⟩
  obtain ⟨g, hg, hhg⟩ := hs.dominated (mem_omegaFunsIn.mpr ⟨hh, hhF⟩)
  obtain ⟨e, he, a, hea, hmono, hfast⟩ := exists_fast hg
  obtain ⟨heV, heF⟩ := mem_omegaFunsIn.mp he
  have heW := hVW heV
  have hae {i : ℕ} {d : ZFSet.{u}} (h : ZFSet.pair (zfNat i) d ∈ e) : d = zfNat (a i) :=
    (isFunction_of_isFunc heF).2 _ _ _ h (hea i)
  -- the finite sets to be captured
  obtain ⟨F, hF, hFF, hFs⟩ := exists_selector_of_definable hwW (hVW hP)
    (P := fun j A ↦ ∀ r ∈ rndBinSeqs.{u}, r ∈ A ↔ r ∈ T₀ ∧ ZFSet.pair j (dom r) ∈ e) (by zfdef)
    fun j hj ↦ by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact exists_mem_of_bounded fun _ _ hr ↦ hae hr.2
  obtain ⟨c, γ, hγ, hc, hc1, hc2⟩ := exists_slow_width (V := V)
  obtain ⟨S, hS, hFS⟩ := hs c γ hγ hc hc1 _ hP F hF hFF
  have hSV := hS.mem
  let Good (J A : ZFSet.{u}) : Prop := ∀ i ∈ J, ∀ s ∈ rndBinSeqs.{u}, ZFSet.pair i (dom s) ∈ e →
    ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ (∃ i' ∈ ZFSet.omega, i' = insert i i ∧
      ZFSet.pair i' (dom t) ∈ e) ∧ ∀ r ∈ A, ¬ t ⊆ r
  have hGood : Definable2 V Good := by zfdef
  let T' := ZFSet.sep (fun s ↦ ∀ J ∈ ZFSet.omega, ∀ d ∈ ZFSet.omega, ZFSet.pair J d ∈ e →
    d ⊆ dom s → ∃ A ∈ TransitiveModel.powersetIn V rndBinSeqs.{u}, ZFSet.pair J A ∈ S ∧ Good J A ∧
      ∃ r ∈ A, r ∈ rndBinSeqs.{u} ∧ dom r = d ∧ r ⊆ s) rndBinSeqs.{u}
  have hT' : T' ∈ V := sep_mem_of_definable (by zfdef) hB
  refine ⟨T', hT', ⟨ZFSet.sep_subset, fun s hsB ↦ ?_⟩, fun x hx s hsB hsx ↦ ?_⟩
  · obtain ⟨n, hsn⟩ := seq_dom hsB
    obtain ⟨s₀, hs₀, hss, hd₀⟩ := exists_level_above hsB (hsn ▸ zfNat_subset_iff.mpr
      (hmono.id_le n))
    have key (J : ℕ) (K : Finset ZFSet.{u}) : ∀ i, i + K.card ≤ J → ∀ s ∈ rndBinSeqs.{u},
        dom s = zfNat (a i) → (∀ A ∈ K, Good (zfNat J) A) → ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧
          dom t = zfNat (a (i + K.card)) ∧ ∀ A ∈ K, ∀ r ∈ A, ¬ t ⊆ r := by
      classical
      induction K using Finset.induction_on with
      | empty => exact fun i _ s hs hd _ ↦ ⟨s, hs, fun _ h ↦ h, by simpa using hd, by simp⟩
      | @insert A K hA ih =>
        intro i hi s hs hd hK
        rw [Finset.card_insert_of_notMem hA] at hi
        obtain ⟨t, ht, hst, ⟨_, -, rfl, hi'⟩, hAt⟩ := hK A (Finset.mem_insert_self _ _) _
          (zfNat_mem_iff.mpr (show i < J by omega)) s hs (hd ▸ hea i)
        obtain ⟨t', ht', htt, hd', h⟩ := ih (i + 1) (by omega) t ht (hae (i := i + 1) hi')
          fun B hB ↦ hK B (Finset.mem_insert_of_mem hB)
        refine ⟨t', ht', fun _ h ↦ htt (hst h), ?_, fun B hB r hr hr' ↦ ?_⟩
        · rw [Finset.card_insert_of_notMem hA, hd']; congr 2; omega
        · rcases Finset.mem_insert.mp hB with rfl | hB
          exacts [hAt r hr fun _ h ↦ hr' (htt h), h B hB r hr hr']
    have hfin : {A | A ∈ slice S (2 * n + 2) ∧ Good (zfNat (2 * n + 2)) A}.encard ≤ c (2 * n + 2) :=
      (Set.encard_le_encard (Set.sep_subset _ _)).trans (hS.bound _)
    have hf : {A | A ∈ slice S (2 * n + 2) ∧ Good (zfNat (2 * n + 2)) A}.Finite :=
      Set.finite_of_encard_le_coe hfin
    have hcard : hf.toFinset.card ≤ c (2 * n + 2) := by
      rw [hf.encard_eq_coe_toFinset_card] at hfin; exact_mod_cast hfin
    obtain ⟨t, ht, hst, hd, hK⟩ := key (2 * n + 2) hf.toFinset n (by have := hc2 n; omega) s₀
      hs₀ hd₀ fun A hA ↦ (hf.mem_toFinset.mp hA).2
    obtain ⟨t', ht', htt, hd'⟩ := exists_level_above ht (n := a (2 * n + 2))
      (hd ▸ zfNat_subset_iff.mpr (hmono.monotone (by have := hc2 n; omega)))
    refine ⟨t', ht', fun _ h ↦ htt (hst (hss h)), fun hm ↦ ?_⟩
    obtain ⟨A, -, hAS, hA, r, hr, hrB, hrd, hrt⟩ := (ZFSet.mem_sep.mp hm).2 _ (zfNat_mem_omega _) _
      (zfNat_mem_omega _) (hea (2 * n + 2)) (hd' ▸ fun _ h ↦ h)
    refine hK A (hf.mem_toFinset.mpr ⟨hAS, hA⟩) r hr ?_
    rw [finSeqs_eq_of_subset_dom (rndBinSeqs_subset_finSeqs hrB) (rndBinSeqs_subset_finSeqs ht')
      hrt (hrd.trans hd'.symm).ge]
    exact htt
  · have hin {r : ZFSet.{u}} (hr : r ∈ rndBinSeqs.{u}) (hrx : r ⊆ x) : r ∈ T₀ :=
      ZFSet.mem_sep.mpr ⟨hr, fun t ht htr ↦ hx t ht fun _ h ↦ hrx (htr h)⟩
    refine ZFSet.mem_sep.mpr ⟨hsB, fun J hJ d hd hJd hds ↦ ?_⟩
    obtain ⟨J, rfl⟩ := mem_omega_iff.mp hJ
    obtain ⟨r, hrB, hrs, hrd⟩ := cut (seq_isFunc hsB) (n := a J) (hae hJd ▸ hds)
    have hA := apply_mem_codomain hFF hJ
    refine ⟨_, hA, hFS (pair_apply_mem (isFunction_of_isFunc hFF)
      ((dom_eq_of_isFunc hFF).symm ▸ hJ)), fun i hi s hs his ↦ ?_, r, (hFs _ hJ r hrB).mpr
        ⟨hin hrB fun _ h ↦ hsx (hrs h), hrd ▸ hea J⟩, hrB, hrd.trans (hae hJd).symm, hrs⟩
    obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp hi
    obtain ⟨t, ht, hst, htT, hdt⟩ := hhs _ (zfNat_mem_omega (a i)) s hs (hae his)
    obtain ⟨t', ht', htt, hd'⟩ := exists_level_above ht (n := a (i + 1)) fun _ hz ↦
      (isOrdinal_zfNat _).isTransitive _ (hfast i) ((isOrdinal_omega.mem (apply_mem_codomain
        (mem_omegaFunsIn.mp hg).2 (zfNat_mem_omega _))).isTransitive _
          (hhg _ (zfNat_mem_omega (a i))) (hdt hz))
    refine ⟨t', ht', fun _ h ↦ htt (hst h), ⟨_, zfNat_mem_omega (i + 1), rfl, hd' ▸ hea (i + 1)⟩,
      fun r hr htr ↦ htT ?_⟩
    have hrB := ((mem_powersetIn hB).mp hA).2 hr
    exact (ZFSet.mem_sep.mp ((hFs _ hJ r hrB).mp hr).1).2 t ht fun _ h ↦ htr (htt h)
end TopologyByExample.Forcing.PartitionForcing
