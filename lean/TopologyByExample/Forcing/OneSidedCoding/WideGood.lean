/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Reduce
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Tactic.Linarith

/-!
# Two open sets of wide trees

Let `D₀` and `D₁` be open sets of wide trees whose union is dense below `T`. If `T` has at least
`2k` immediate successors at each node from `s` on, then `s` is good for `D₀` or for `D₁`, that is,
some wide tree above `s` with splitting `k` reaches one of the two sets at a finite level
(`good_or_good`). Indeed a node which is good for neither has at most `2k - 2` immediate successors
which are good for one of them. So the nodes which are good for neither would contain a wide tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing PartitionForcing.Different

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D D₀ D₁ s T : ZFSet.{u}} {k m : ℕ}

/-- Suppose that nodes without the property `P` have fewer than `k` immediate successors with it.
Then above a node without the property there is a wide tree of nodes without it. -/
theorem exists_avoiding {P : ZFSet.{u} → Prop} (hg : Definable1 V P) (hT : IsWide V T) (hs : s ∈ T)
    (hth : ∀ t ∈ T, s ⊆ t → Splits (k + 1) T t)
    (hfew : ∀ t ∈ T, s ⊆ t → ¬ P t → {v | v ∈ succs T t ∧ P v}.encard < k) (hbad : ¬ P s) :
    ∃ S, IsWide V S ∧ S ⊆ T ∧ s ∈ S ∧ (∀ t ∈ S, t ⊆ s ∨ s ⊆ t) ∧
      ∀ t ∈ S, s ⊆ t → ¬ P t := by
  have hTm := hT.mem
  have hsV := trans hTm hs
  have hs' := hT.seq hs
  let S := ZFSet.sep (fun t ↦ t ⊆ s ∨ (s ⊆ t ∧ ∀ v ∈ T, s ⊆ v → v ⊆ t →
    ¬ P v)) T
  have hS : S ∈ V := sep_mem_of_definable (by zfdef [hg]) hTm
  have hSi {t} : t ∈ S ↔ t ∈ T ∧ (t ⊆ s ∨ (s ⊆ t ∧ ∀ v ∈ T, s ⊆ v → v ⊆ t →
    ¬ P v)) := ZFSet.mem_sep
  have hST : S ⊆ T := fun _ h ↦ (hSi.mp h).1
  have hsS : s ∈ S := hSi.mpr ⟨hs, .inl fun _ h ↦ h⟩
  have hnot t (ht : t ∈ S) (hst : s ⊆ t) : ¬ P t := by
    obtain ⟨htT, h | ⟨-, h⟩⟩ := hSi.mp ht
    · obtain rfl := eq_of_lh hs' (hT.seq htT) hst (lh_mono (hT.seq htT) hs' h)
      exact hbad
    · exact fun h' ↦ h t htT hst (fun _ h ↦ h) h'
  have hsucc {j : ℕ} {t} (ht : t ∈ S) (hst : s ⊆ t) (hj : Splits (j + k) T t) : Splits j S t := by
    have htT := hST ht
    let A := {v | v ∈ succs T t ∧ P v}
    have hA : A.encard < k := hfew t htT hst (hnot t ht hst)
    have hsub : {v | v ∈ succs T t} ⊆ {v | v ∈ succs S t} ∪ A := fun v hv ↦ by
      by_cases hgv : P v
      · exact .inr ⟨hv, hgv⟩
      · obtain ⟨hvT, htv, hl⟩ := (hT.mem_succs htT).mp hv
        refine .inl (ZFSet.mem_sep.mpr ⟨hSi.mpr ⟨hvT, .inr ⟨fun _ h ↦ htv (hst h),
          fun w hw hsw hwv hg ↦ ?_⟩⟩, (ZFSet.mem_sep.mp hv).2⟩)
        have hwl := lh_mono (hT.seq hw) (hT.seq hvT) hwv
        by_cases hlw : lh v ≤ lh w
        · obtain rfl := eq_of_lh (hT.seq hw) (hT.seq hvT) hwv hlw
          exact hgv hg
        · have hwt := sub_of_lh (hT.seq hw) (hT.seq htT) (hT.seq hvT) hwv htv (by omega)
          rcases (hSi.mp ht).2 with h | ⟨-, h⟩
          · obtain rfl := eq_of_lh hs' (hT.seq hw) hsw
              ((lh_mono (hT.seq hw) (hT.seq htT) hwt).trans (lh_mono (hT.seq htT) hs' h))
            exact hbad hg
          · exact h w hw hsw hwt hg
    have h := (hj.trans (Set.encard_le_encard hsub)).trans (Set.encard_union_le _ _)
    obtain ⟨a, ha⟩ := ENat.ne_top_iff_exists.mp (ne_top_of_lt hA)
    rw [← ha] at h hA
    by_contra hc
    have hc := not_le.mp hc
    obtain ⟨b, hb⟩ := ENat.ne_top_iff_exists.mp (ne_top_of_lt hc)
    rw [← hb] at hc
    change _ ≤ size (succs S t) + _ at h
    rw [← hb] at h
    norm_cast at h hc hA
    omega
  have hcomp t (ht : t ∈ S) : t ⊆ s ∨ s ⊆ t := (hSi.mp ht).2.imp id fun h ↦ h.1
  refine ⟨S, ⟨hS, fun _ h ↦ hT.sub (hST h), ⟨s, hsS⟩, fun t ht v hv hvt ↦ ?_, fun t ht ↦ ?_,
    fun j ↦ ?_⟩, hST, hsS, hcomp, hnot⟩
  · obtain ⟨htT, h⟩ := hSi.mp ht
    have hvT := hT.down t htT v hv hvt
    refine hSi.mpr ⟨hvT, ?_⟩
    rcases h with h | ⟨hst, h⟩
    · exact .inl fun _ hx ↦ h (hvt hx)
    · exact (finSeqs_prefix_linear hv hs' (hT.seq htT) hvt hst).imp id fun hsv ↦
        ⟨hsv, fun w hw hsw hwv ↦ h w hw hsw fun _ hx ↦ hvt (hwv hx)⟩
  · by_cases hst : s ⊆ t
    · have := hsucc (j := 1) ht hst ((hth t (hST ht) hst).mono (by omega))
      rw [Splits, Nat.cast_one] at this
      obtain ⟨v, hv⟩ := Set.one_le_encard_iff_nonempty.mp this
      exact ⟨v, hv⟩
    · have hts := (hcomp t ht).resolve_right hst
      have hl : lh t < lh s := by
        by_contra hl
        exact hst (eq_of_lh (hT.seq (hST ht)) hs' hts (not_lt.mp hl) ▸ fun _ h ↦ h)
      obtain ⟨v, hv, htv, hvs, hlv⟩ := exists_between (hT.seq (hST ht)) hs' hts hl
      have hvT := hT.down s hs v hv hvs
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hSi.mpr ⟨hvT, .inl hvs⟩,
        (ZFSet.mem_sep.mp ((hT.mem_succs (hST ht)).mpr ⟨hvT, htv, hlv⟩)).2⟩⟩
  · obtain ⟨m, hm⟩ := hT.wide (j + k)
    refine ⟨max m (lh s), fun t ht hl ↦ hsucc ht ?_ (hm t (hST ht) (by omega))⟩
    exact sub_of_comparable hs' (hT.seq (hST ht)) (hcomp t ht).symm (by omega)

/-- **Two open sets.** If the union of two open sets is dense below a wide tree with splitting `2k`
above `s`, then `s` is good for one of them, with splitting `k`. -/
theorem good_or_good (hD₀ : D₀ ∈ V) (hD₁ : D₁ ∈ V) (hT : IsWide V T) (hs : s ∈ T) (hk : 1 ≤ k)
    (hth : ∀ t ∈ T, s ⊆ t → Splits (2 * k) T t)
    (h : ∀ S, IsWide V S → S ⊆ T → ∀ n, ∃ t ∈ S, n ≤ lh t ∧ (Good V D₀ T k t ∨ Good V D₁ T k t)) :
    Good V D₀ T k s ∨ Good V D₁ T k s := by
  by_contra hbad
  have h₀ := definable_good hD₀ hT k
  have h₁ := definable_good hD₁ hT k
  have hfew t (ht : t ∈ T) (hn : ¬ ((t ∈ T ∧ Good V D₀ T k t) ∨ (t ∈ T ∧ Good V D₁ T k t))) :
      {v | v ∈ succs T t ∧ ((v ∈ T ∧ Good V D₀ T k v) ∨ (v ∈ T ∧ Good V D₁ T k v))}.encard <
        (2 * k - 1 : ℕ) := by
    have hfew {D : ZFSet.{u}} (hD : ¬ Good V D T k t) :
        {v | v ∈ succs T t ∧ Good V D T k v}.encard < k :=
      lt_of_not_ge fun h ↦ hD (good_of_succs hT ht hk h)
    have hA₀ := hfew fun h ↦ hn (.inl ⟨ht, h⟩)
    have hA₁ := hfew fun h ↦ hn (.inr ⟨ht, h⟩)
    have hsub : {v | v ∈ succs T t ∧ ((v ∈ T ∧ Good V D₀ T k v) ∨ (v ∈ T ∧ Good V D₁ T k v))} ⊆
        {v | v ∈ succs T t ∧ Good V D₀ T k v} ∪ {v | v ∈ succs T t ∧ Good V D₁ T k v} :=
      fun v hv ↦ hv.2.imp (⟨hv.1, ·.2⟩) (⟨hv.1, ·.2⟩)
    refine ((Set.encard_le_encard hsub).trans (Set.encard_union_le _ _)).trans_lt ?_
    obtain ⟨a, ha⟩ := ENat.ne_top_iff_exists.mp (ne_top_of_lt hA₀)
    obtain ⟨b, hb⟩ := ENat.ne_top_iff_exists.mp (ne_top_of_lt hA₁)
    rw [← ha] at hA₀ ⊢
    rw [← hb] at hA₁ ⊢
    norm_cast at hA₀ hA₁ ⊢
    omega
  obtain ⟨S, hS, hST, -, hc, hnot⟩ := exists_avoiding (k := 2 * k - 1)
    (P := fun t ↦ (t ∈ T ∧ Good V D₀ T k t) ∨ (t ∈ T ∧ Good V D₁ T k t)) (h₀.or h₁) hT hs
    (fun t ht hst ↦ (hth t ht hst).mono (by omega)) (fun t ht _ hn ↦ hfew t ht hn)
    fun h ↦ hbad (h.imp And.right And.right)
  obtain ⟨t, ht, hlt, hg⟩ := h S hS hST (lh s)
  exact hnot t ht (sub_of_comparable (hT.seq hs) (hS.seq ht) (hc t ht).symm hlt)
    (hg.imp (⟨hST ht, ·⟩) (⟨hST ht, ·⟩))

/-- If all nodes of length `m` are good, then a wide tree which agrees with the given one up to
length `m` reaches the set at a finite level. -/
theorem reduced_of_good (hT : IsWide V T)
    (hgood : ∀ s ∈ T, lh s = m → Good V D T k s) : ∃ U h, Reduced V D T m k U h := by
  have hroot : (∅ : ZFSet.{u}) ∈ T := by
    obtain ⟨s, hs⟩ := hT.ne
    exact hT.down s hs _ empty_mem_finSeqs_omega (ZFSet.empty_subset _)
  have hlev {t} (ht : t ∈ T) (hl : lh t ≤ m) := hT.exists_above ht hl
  have h0 : lh (∅ : ZFSet.{u}) = 0 := by
    refine lh_eq empty_mem_finSeqs_omega (ZFSet.ext fun x ↦ ?_)
    exact iff_of_false (fun h ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp h
      exact ZFSet.notMem_empty _ hy) (ZFSet.notMem_empty x)
  obtain ⟨U, e, hU, hUT, hLU, -, hth', hhit⟩ := exists_glue (n := m) (D := D) (k := k) hT
    (L := {s | s ∈ T ∧ lh s = m}) ((finite_level m).subset fun s hs ↦ ⟨hT.sub hs.1, hs.2⟩) (by
      obtain ⟨t, ht, -, hl⟩ := hlev hroot (h0 ▸ Nat.zero_le _)
      exact ⟨t, ht, hl⟩) (fun s hs ↦ hs.2) fun s hs ↦ hgood s hs.1 hs.2
  refine ⟨U, e, hU, hUT, fun t ht hl ↦ ?_, hth', hhit⟩
  obtain ⟨v, hv, htv, hlv⟩ := hlev ht hl
  exact hU.down v (hLU ⟨hv, hlv⟩) t (hT.seq ht) htv

end TopologyByExample.Forcing.OneSidedCoding
