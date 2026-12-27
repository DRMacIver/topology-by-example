/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Trees
public import TopologyByExample.Forcing.Sequence.Subtrees
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Tactic.Linarith

/-!
# Meeting a dense set of wide trees at a finite level

Let `D` be a set of wide trees. A node is good if some wide tree of nodes comparable with it, with
large splitting above it, has the property that the parts above its nodes of some length belong to
`D`. A node with many good immediate successors is good. So if a node of a tree with twice as
large splitting is not good, then above it there is a wide tree without good nodes. This shows that
a dense set `D` is met at a finite level after halving the splitting.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D s t S T U : ZFSet.{u}} {h k m n : ℕ}

/-- The wide tree `U` agrees with `T` up to length `m`, splits by `k` from there on, and its
parts above the nodes of length at least `h` belong to `D`. -/
structure Reduced (V : Set ZFSet.{u}) (D T : ZFSet.{u}) (m k : ℕ) (U : ZFSet.{u}) (h : ℕ) :
    Prop where
  wide : IsWide V U
  sub : U ⊆ T
  low : ∀ t ∈ T, lh t ≤ m → t ∈ U
  thick : ∀ t ∈ U, m ≤ lh t → Splits k U t
  hit : ∀ t ∈ U, h ≤ lh t → subtreeAt U t ∈ D

/-- Above `s`, the wide tree `U` splits by `k` and reaches `D` at a finite level. -/
structure Reaches (V : Set ZFSet.{u}) (D T : ZFSet.{u}) (k : ℕ) (s U : ZFSet.{u}) (h : ℕ) :
    Prop where
  wide : IsWide V U
  sub : U ⊆ T
  mem : s ∈ U
  comp : ∀ t ∈ U, t ⊆ s ∨ s ⊆ t
  thick : ∀ t ∈ U, s ⊆ t → Splits k U t
  hit : ∀ t ∈ U, h ≤ lh t → subtreeAt U t ∈ D

/-- Some wide tree above `s` reaches `D` at a finite level. -/
def Good (V : Set ZFSet.{u}) (D T : ZFSet.{u}) (k : ℕ) (s : ZFSet.{u}) : Prop :=
  ∃ U h, Reaches V D T k s U h

/-- Finitely many wide trees above nodes of the same length have a wide union. -/
theorem exists_glue (hT : IsWide V T) {L : Set ZFSet.{u}} (hL : L.Finite) (hne : L.Nonempty)
    (hl : ∀ s ∈ L, lh s = n) (h : ∀ s ∈ L, Good V D T k s) :
    ∃ U h, IsWide V U ∧ U ⊆ T ∧ L ⊆ {s | s ∈ U} ∧ (∀ t ∈ U, ∃ s ∈ L, t ⊆ s ∨ s ⊆ t) ∧
      (∀ t ∈ U, n ≤ lh t → Splits k U t) ∧ ∀ t ∈ U, h ≤ lh t → subtreeAt U t ∈ D := by
  choose! F e hF using h
  obtain ⟨A, hA, hAi⟩ := finite_mem (V := V) (hL.image F) (by
    rintro _ ⟨s, hs, rfl⟩
    exact (hF s hs).wide.mem)
  let U := ZFSet.sUnion A
  have hU {t} : t ∈ U ↔ ∃ s ∈ L, t ∈ F s := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨B, hB, ht⟩
      obtain ⟨s, hs, rfl⟩ := (hAi B).mp hB
      exact ⟨s, hs, ht⟩
    · rintro ⟨s, hs, ht⟩
      exact ⟨_, (hAi _).mpr ⟨s, hs, rfl⟩, ht⟩
  have hFU {s} (hs : s ∈ L) : F s ⊆ U := fun _ ht ↦ hU.mpr ⟨s, hs, ht⟩
  have hsub : U ⊆ T := fun t ht ↦ by
    obtain ⟨s, hs, ht⟩ := hU.mp ht
    exact (hF s hs).sub ht
  have hseq {s} (hs : s ∈ L) := (hF s hs).wide.seq (hF s hs).mem
  have habove {s t} (hs : s ∈ L) (ht : t ∈ F s) (hn : n ≤ lh t) : s ⊆ t :=
    sub_of_comparable (hseq hs) ((hF s hs).wide.seq ht) ((hF s hs).comp t ht).symm (hl s hs ▸ hn)
  have huniq {s t x} (hs : s ∈ L) (ht : t ∈ F s) (hn : n ≤ lh t) (hx : x ∈ U) (htx : t ⊆ x) :
      x ∈ F s := by
    obtain ⟨s', hs', hx⟩ := hU.mp hx
    have hxs := (hF s' hs').wide.seq hx
    have htl := lh_mono ((hF s hs).wide.seq ht) hxs htx
    have h₁ : s ⊆ s' := sub_of_lh (hseq hs) (hseq hs') hxs
      (fun _ h ↦ htx (habove hs ht hn h)) (habove hs' hx (hn.trans htl))
      (by rw [hl s hs, hl s' hs'])
    exact eq_of_lh (hseq hs) (hseq hs') h₁ (by rw [hl s hs, hl s' hs']) ▸ hx
  have hsplit {j : ℕ} {s t} (hs : s ∈ L) (h : Splits j (F s) t) : Splits j U t :=
    h.enlarge (hFU hs)
  obtain ⟨b, hb⟩ := (hL.image e).bddAbove
  have hb' {s} (hs : s ∈ L) : e s ≤ b := hb ⟨s, hs, rfl⟩
  refine ⟨U, max b n, ⟨sUnion_mem hA, fun t ht ↦ hT.sub (hsub ht), ?_, fun t ht v hv hvt ↦ ?_,
    fun t ht ↦ ?_, fun j ↦ ?_⟩, hsub, fun s hs ↦ hU.mpr ⟨s, hs, (hF s hs).mem⟩, fun t ht ↦ ?_,
    fun t ht hn ↦ ?_, fun t ht hn ↦ ?_⟩
  · obtain ⟨s, hs⟩ := hne
    exact ⟨s, hU.mpr ⟨s, hs, (hF s hs).mem⟩⟩
  · obtain ⟨s, hs, ht⟩ := hU.mp ht
    exact hU.mpr ⟨s, hs, (hF s hs).wide.down t ht v hv hvt⟩
  · obtain ⟨s, hs, ht⟩ := hU.mp ht
    obtain ⟨v, hv⟩ := (hF s hs).wide.next t ht
    obtain ⟨hv, h⟩ := ZFSet.mem_sep.mp hv
    exact ⟨v, ZFSet.mem_sep.mpr ⟨hFU hs hv, h⟩⟩
  · have hw s (hs : s ∈ L) := (hF s hs).wide.wide j
    choose! g hg using hw
    obtain ⟨c, hc⟩ := (hL.image g).bddAbove
    refine ⟨c, fun t ht hct ↦ ?_⟩
    obtain ⟨s, hs, ht⟩ := hU.mp ht
    exact hsplit hs (hg s hs t ht ((hc ⟨s, hs, rfl⟩ : g s ≤ c).trans hct))
  · obtain ⟨s, hs, ht⟩ := hU.mp ht
    exact ⟨s, hs, (hF s hs).comp t ht⟩
  · obtain ⟨s, hs, ht⟩ := hU.mp ht
    exact hsplit hs ((hF s hs).thick t ht (habove hs ht hn))
  · obtain ⟨s, hs, ht'⟩ := hU.mp ht
    have hn' : n ≤ lh t := (le_max_right _ _).trans hn
    have he : subtreeAt U t = subtreeAt (F s) t := ZFSet.ext fun x ↦ by
      rw [mem_subtreeAt, mem_subtreeAt]
      refine ⟨fun ⟨hx, hc⟩ ↦ ⟨?_, hc⟩, fun ⟨hx, hc⟩ ↦ ⟨hFU hs hx, hc⟩⟩
      rcases hc with hc | hc
      · exact (hF s hs).wide.down t ht' x (full_sub (hT.sub (hsub hx))) hc
      · exact huniq hs ht' hn' hx hc
    rw [he]
    exact (hF s hs).hit t ht' ((hb' hs).trans ((le_max_left _ _).trans hn))

/-- A node with at least `k` good immediate successors is good. -/
theorem good_of_succs (hT : IsWide V T) (hs : s ∈ T) (hk : 1 ≤ k)
    (h : (k : ℕ∞) ≤ {t | t ∈ succs T s ∧ Good V D T k t}.encard) : Good V D T k s := by
  have hsf := hT.sub hs
  have hs' := full_sub hsf
  have hmem {t} (ht : t ∈ succs T s) := (hT.mem_succs hs).mp ht
  obtain ⟨U, e, hU, hUT, hLU, hc, hth, hhit⟩ := exists_glue (n := lh s + 1) (D := D) (k := k) hT
    (L := {t | t ∈ succs T s ∧ Good V D T k t})
    ((finite_succs hT.sub hsf).subset fun t ht ↦ ht.1)
    (Set.encard_pos.mp (lt_of_lt_of_le (by exact_mod_cast hk) h))
    (fun t ht ↦ (hmem ht.1).2.2) fun t ht ↦ ht.2
  have hcomp t (ht : t ∈ U) : t ⊆ s ∨ s ⊆ t := by
    obtain ⟨v, hv, hc⟩ := hc t ht
    obtain ⟨hvT, hsv, -⟩ := hmem hv.1
    rcases hc with hc | hc
    · exact finSeqs_prefix_linear (hU.seq ht) hs' (hT.seq hvT) hc hsv
    · exact .inr fun _ h ↦ hc (hsv h)
  refine ⟨U, e, hU, hUT, ?_, hcomp, fun t ht hst ↦ ?_, hhit⟩
  · obtain ⟨t, ht⟩ := hU.ne
    obtain ⟨v, hv, -⟩ := hc t ht
    exact hU.down v (hLU hv) s hs' (hmem hv.1).2.1
  · by_cases hl : lh s + 1 ≤ lh t
    · exact hth t ht hl
    · obtain rfl := eq_of_lh hs' (hU.seq ht) hst (by omega)
      refine h.trans (Set.encard_le_encard fun v hv ↦ ?_)
      exact ZFSet.mem_sep.mpr ⟨hLU hv, (ZFSet.mem_sep.mp hv.1).2⟩

/-- Being good is definable. -/
theorem definable_good (hD : D ∈ V) (hT : IsWide V T) (k : ℕ) :
    Definable1 V fun s ↦ s ∈ T ∧ Good V D T k s := by
  have hTm := hT.mem
  have hw := definable_isWide (V := V)
  have hi := definable_hasInjectionIn (V := V)
  have hkV : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  have h : Definable1 V fun s ↦ s ∈ T ∧ ∃ U ∈ V, IsWide V U ∧ U ⊆ T ∧ s ∈ U ∧
      (∀ t ∈ U, t ⊆ s ∨ s ⊆ t) ∧ (∀ t ∈ U, s ⊆ t → HasInjectionIn V (zfNat k) (succs U t)) ∧
      ∃ h ∈ ZFSet.omega.{u}, ∀ t ∈ U, h ⊆ dom t → subtreeAt U t ∈ D := by
    zfdef [hw, hi, DefTerm.succs (.var _) (.var _), DefTerm.subtreeAt (.var _) (.var _)]
  refine h.of_iff fun ρ _ ↦ and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro ⟨U, hUm, hU, h₁, h₂, h₃, h₄, h, hh, h₅⟩
    obtain ⟨h, rfl⟩ := mem_omega_iff.mp hh
    exact ⟨U, h, hU, h₁, h₂, h₃, fun t ht hst ↦ (splits_iff hUm (trans hUm ht) hU.sub
      (hU.sub ht)).mpr (h₄ t ht hst), fun t ht hl ↦ h₅ t ht ((le_lh (hU.seq ht)).mpr hl)⟩
  · rintro ⟨U, h, hU, h₁, h₂, h₃, h₄, h₅⟩
    exact ⟨U, hU.mem, hU, h₁, h₂, h₃, fun t ht hst ↦ (splits_iff hU.mem (trans hU.mem ht) hU.sub
      (hU.sub ht)).mp (h₄ t ht hst), _, zfNat_mem_omega h, fun t ht hl ↦
        h₅ t ht ((le_lh (hU.seq ht)).mp hl)⟩

/-- Above a node which is not good there is a wide tree without good nodes. -/
theorem exists_bad (hD : D ∈ V) (hT : IsWide V T) (hs : s ∈ T) (hk : 1 ≤ k)
    (hth : ∀ t ∈ T, s ⊆ t → Splits (2 * k) T t) (hbad : ¬ Good V D T k s) :
    ∃ S, IsWide V S ∧ S ⊆ T ∧ s ∈ S ∧ (∀ t ∈ S, t ⊆ s ∨ s ⊆ t) ∧
      ∀ t ∈ S, s ⊆ t → ¬ Good V D T k t := by
  have hTm := hT.mem
  have hsV := trans hTm hs
  have hs' := hT.seq hs
  have hg := definable_good hD hT k
  let S := ZFSet.sep (fun t ↦ t ⊆ s ∨ (s ⊆ t ∧ ∀ v ∈ T, s ⊆ v → v ⊆ t →
    ¬ (v ∈ T ∧ Good V D T k v))) T
  have hS : S ∈ V := sep_mem_of_definable (by zfdef [hg]) hTm
  have hSi {t} : t ∈ S ↔ t ∈ T ∧ (t ⊆ s ∨ (s ⊆ t ∧ ∀ v ∈ T, s ⊆ v → v ⊆ t →
    ¬ (v ∈ T ∧ Good V D T k v))) := ZFSet.mem_sep
  have hST : S ⊆ T := fun _ h ↦ (hSi.mp h).1
  have hsS : s ∈ S := hSi.mpr ⟨hs, .inl fun _ h ↦ h⟩
  have hnot t (ht : t ∈ S) (hst : s ⊆ t) : ¬ Good V D T k t := by
    obtain ⟨htT, h | ⟨-, h⟩⟩ := hSi.mp ht
    · obtain rfl := eq_of_lh hs' (hT.seq htT) hst (lh_mono (hT.seq htT) hs' h)
      exact hbad
    · exact fun h' ↦ h t htT hst (fun _ h ↦ h) ⟨htT, h'⟩
  have hsucc {j : ℕ} {t} (ht : t ∈ S) (hst : s ⊆ t) (hj : Splits (j + k) T t) : Splits j S t := by
    have htT := hST ht
    let A := {v | v ∈ succs T t ∧ Good V D T k v}
    have hA : A.encard < k := lt_of_not_ge fun h ↦ hnot t ht hst (good_of_succs hT htT hk h)
    have hsub : {v | v ∈ succs T t} ⊆ {v | v ∈ succs S t} ∪ A := fun v hv ↦ by
      by_cases hgv : Good V D T k v
      · exact .inr ⟨hv, hgv⟩
      · obtain ⟨hvT, htv, hl⟩ := (hT.mem_succs htT).mp hv
        refine .inl (ZFSet.mem_sep.mpr ⟨hSi.mpr ⟨hvT, .inr ⟨fun _ h ↦ htv (hst h),
          fun w hw hsw hwv hg ↦ ?_⟩⟩, (ZFSet.mem_sep.mp hv).2⟩)
        have hwl := lh_mono (hT.seq hw) (hT.seq hvT) hwv
        by_cases hlw : lh v ≤ lh w
        · obtain rfl := eq_of_lh (hT.seq hw) (hT.seq hvT) hwv hlw
          exact hgv hg.2
        · have hwt := sub_of_lh (hT.seq hw) (hT.seq htT) (hT.seq hvT) hwv htv (by omega)
          rcases (hSi.mp ht).2 with h | ⟨-, h⟩
          · obtain rfl := eq_of_lh hs' (hT.seq hw) hsw
              ((lh_mono (hT.seq hw) (hT.seq htT) hwt).trans (lh_mono (hT.seq htT) hs' h))
            exact hbad hg.2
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

/-- **Reduction.** If every wide subtree has long good nodes, then `D` is met at a finite level
by a tree which agrees with the given one up to length `m`. -/
theorem exists_reduced (hD : D ∈ V) (hT : IsWide V T) (hk : 1 ≤ k)
    (hth : ∀ t ∈ T, m ≤ lh t → Splits (2 * k) T t)
    (h : ∀ S, IsWide V S → S ⊆ T → ∀ n, ∃ t ∈ S, n ≤ lh t ∧ Good V D T k t) :
    ∃ U h, Reduced V D T m k U h := by
  have hgood s (hs : s ∈ T) (hl : lh s = m) : Good V D T k s := by
    by_contra hbad
    obtain ⟨S, hS, hST, -, hc, hnot⟩ := exists_bad hD hT hs hk (fun t ht hst ↦
      hth t ht (hl ▸ lh_mono (hT.seq hs) (hT.seq ht) hst)) hbad
    obtain ⟨t, ht, hlt, hg⟩ := h S hS hST (lh s)
    exact hnot t ht (sub_of_comparable (hT.seq hs) (hS.seq ht) (hc t ht).symm hlt) hg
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

/-- A set of wide trees which is dense and closed under smaller trees gives long good nodes. -/
theorem good_of_mem {a : ZFSet.{u}} (ha : IsWide V a) (haT : a ⊆ T)
    (hopen : ∀ b, IsWide V b → b ⊆ a → b ∈ D) (k n : ℕ) :
    ∃ t ∈ a, n ≤ lh t ∧ Good V D T k t := by
  obtain ⟨m, hm⟩ := ha.wide k
  obtain ⟨s, hs⟩ := ha.ne
  obtain ⟨t, ht, -, hl⟩ := ha.exists_above hs (n := max (lh s) (max m n)) (le_max_left _ _)
  have hct : t ∈ subtreeAt a t := mem_subtreeAt.mpr ⟨ht, .inl fun _ h ↦ h⟩
  have hw := ha.cone ht
  refine ⟨t, ht, by omega, subtreeAt a t, 0, hw, fun _ h ↦ haT (subtreeAt_subset h), hct,
    fun v hv ↦ (mem_subtreeAt.mp hv).2, fun v hv htv ↦ ?_, fun v hv _ ↦
      hopen _ (hw.cone hv) fun _ h ↦ subtreeAt_subset (subtreeAt_subset h)⟩
  have := lh_mono (ha.seq ht) (hw.seq hv) htv
  rw [Splits, succs_cone htv]
  exact hm v (subtreeAt_subset hv) (by omega)

end TopologyByExample.Forcing.PartitionForcing.Different
