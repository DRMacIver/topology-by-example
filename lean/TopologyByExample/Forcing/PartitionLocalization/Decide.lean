/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Primitive
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PartitionForcing.Different.Fusion
public import TopologyByExample.Forcing.PartitionLocalization.Basic
public import TopologyByExample.Forcing.Sequence.Subtrees
import Mathlib.Data.Set.Finite.Lattice

/-!
# Reduction of fat trees

Let `𝒟` be a set of fat trees which is dense and closed under smaller trees. Every fat tree has a
fat subtree with the same nodes up to a given length, whose parts above all sufficiently long nodes
belong to `𝒟`. The exponent of the splitting above the given length decreases by one. The proof is
the one for wide trees (`PartitionForcing.Different.exists_reduced`), where the number of immediate
successors is replaced by big sets of labels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionLocalization

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {𝒟 s t v S T U : ZFSet.{u}} {h j k m n : ℕ}

/-- The fat tree `U` agrees with `T` up to length `m`, splits with exponent `k` from there on, and
its parts above the nodes of length at least `h` belong to `𝒟`. -/
structure Reduced (D : Params M) (V : Set ZFSet.{u}) (𝒟 T : ZFSet.{u}) (m k : ℕ) (U : ZFSet.{u})
    (h : ℕ) : Prop where
  fat : IsFat D V U
  sub : U ⊆ T
  low : ∀ t ∈ T, lh t ≤ m → t ∈ U
  thick : ∀ t ∈ U, m ≤ lh t → Spl D k U t
  hit : ∀ t ∈ U, h ≤ lh t → subtreeAt U t ∈ 𝒟

/-- Above `s`, the fat tree `U` splits with exponent `k` and reaches `𝒟` at a finite level. -/
structure Reaches (D : Params M) (V : Set ZFSet.{u}) (𝒟 T : ZFSet.{u}) (k : ℕ) (s U : ZFSet.{u})
    (h : ℕ) : Prop where
  fat : IsFat D V U
  sub : U ⊆ T
  mem : s ∈ U
  comp : ∀ t ∈ U, t ⊆ s ∨ s ⊆ t
  thick : ∀ t ∈ U, s ⊆ t → Spl D k U t
  hit : ∀ t ∈ U, h ≤ lh t → subtreeAt U t ∈ 𝒟

/-- Some fat tree above `s` reaches `𝒟` at a finite level. -/
def Good (D : Params M) (V : Set ZFSet.{u}) (𝒟 T : ZFSet.{u}) (k : ℕ) (s : ZFSet.{u}) : Prop :=
  ∃ U h, Reaches D V 𝒟 T k s U h

/-- Finitely many fat trees above nodes of the same length have a fat union. -/
theorem exists_glue (hT : IsFat D V T) {L : Set ZFSet.{u}} (hL : L.Finite) (hne : L.Nonempty)
    (hl : ∀ s ∈ L, lh s = n) (h : ∀ s ∈ L, Good D V 𝒟 T k s) :
    ∃ U h, IsFat D V U ∧ U ⊆ T ∧ L ⊆ {s | s ∈ U} ∧ (∀ t ∈ U, ∃ s ∈ L, t ⊆ s ∨ s ⊆ t) ∧
      (∀ t ∈ U, n ≤ lh t → Spl D k U t) ∧ ∀ t ∈ U, h ≤ lh t → subtreeAt U t ∈ 𝒟 := by
  choose! F e hF using h
  obtain ⟨A, hA, hAi⟩ := PartitionForcing.finite_mem (V := V) (hL.image F) (by
    rintro _ ⟨s, hs, rfl⟩
    exact (hF s hs).fat.mem)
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
  have hseq {s} (hs : s ∈ L) := (hF s hs).fat.seq (hF s hs).mem
  have habove {s t} (hs : s ∈ L) (ht : t ∈ F s) (hn : n ≤ lh t) : s ⊆ t :=
    sub_of_comparable (hseq hs) ((hF s hs).fat.seq ht) ((hF s hs).comp t ht).symm (hl s hs ▸ hn)
  have huniq {s t x} (hs : s ∈ L) (ht : t ∈ F s) (hn : n ≤ lh t) (hx : x ∈ U) (htx : t ⊆ x) :
      x ∈ F s := by
    obtain ⟨s', hs', hx⟩ := hU.mp hx
    have hxs := (hF s' hs').fat.seq hx
    have htl := lh_mono ((hF s hs).fat.seq ht) hxs htx
    have h₁ : s ⊆ s' := sub_of_lh (hseq hs) (hseq hs') hxs
      (fun _ h ↦ htx (habove hs ht hn h)) (habove hs' hx (hn.trans htl))
      (by rw [hl s hs, hl s' hs'])
    exact eq_of_lh (hseq hs) (hseq hs') h₁ (by rw [hl s hs, hl s' hs']) ▸ hx
  have hsplit {j : ℕ} {s t} (hs : s ∈ L) (h : Spl D j (F s) t) : Spl D j U t :=
    h.enlarge (hFU hs)
  obtain ⟨b, hb⟩ := (hL.image e).bddAbove
  have hb' {s} (hs : s ∈ L) : e s ≤ b := hb ⟨s, hs, rfl⟩
  refine ⟨U, max b n, ⟨sUnion_mem hA, ⟨fun t ht ↦ hT.tree.sub (hsub ht), ?_, fun t ht v hv hvt ↦ ?_,
    fun t ht ↦ ?_⟩, fun j ↦ ?_⟩, hsub, fun s hs ↦ hU.mpr ⟨s, hs, (hF s hs).mem⟩, fun t ht ↦ ?_,
    fun t ht hn ↦ ?_, fun t ht hn ↦ ?_⟩
  · obtain ⟨s, hs⟩ := hne
    exact hU.mpr ⟨s, hs, (hF s hs).fat.tree.ne⟩
  · obtain ⟨s, hs, ht⟩ := hU.mp ht
    exact hU.mpr ⟨s, hs, (hF s hs).fat.tree.down t ht v hv hvt⟩
  · obtain ⟨s, hs, ht⟩ := hU.mp ht
    exact ((hF s hs).fat.tree.next t ht).imp fun _ h ↦ hFU hs h
  · have hw s (hs : s ∈ L) := (hF s hs).fat.big j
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
      · exact (hF s hs).fat.tree.down t ht' x (hT.seq (hsub hx)) hc
      · exact huniq hs ht' hn' hx hc
    rw [he]
    exact (hF s hs).hit t ht' ((hb' hs).trans ((le_max_left _ _).trans hn))

/-- The labels of the good immediate successors. -/
def goodLab (D : Params M) (V : Set ZFSet.{u}) (𝒟 T : ZFSet.{u}) (k : ℕ) (s : ZFSet.{u}) : Set ℕ :=
  {d | snoc s (zfNat d) ∈ T ∧ Good D V 𝒟 T k (snoc s (zfNat d))}

/-- A node with a big set of labels of good immediate successors is good. -/
theorem good_of_succs (hT : IsFat D V T) (hs : s ∈ T)
    (h : D.HasBig (lh s) k (goodLab D V 𝒟 T k s)) : Good D V 𝒟 T k s := by
  have hs' := hT.seq hs
  obtain ⟨d₀, hd₀⟩ := hasBig_nonempty h
  obtain ⟨U, e, hU, hUT, hLU, hc, hth, hhit⟩ := exists_glue (n := lh s + 1) (𝒟 := 𝒟) (k := k) hT
    (L := {t | ∃ d ∈ goodLab D V 𝒟 T k s, t = snoc s (zfNat d)})
    ((D.finite_level (lh s + 1)).subset fun t ⟨d, hd, ht⟩ ↦
      ht ▸ ⟨hT.tree.sub hd.1, lh_snoc hs' d⟩) ⟨_, d₀, hd₀, rfl⟩
    (fun t ⟨d, _, ht⟩ ↦ ht ▸ lh_snoc hs' d) fun t ⟨d, hd, ht⟩ ↦ ht ▸ hd.2
  have hcomp t (ht : t ∈ U) : t ⊆ s ∨ s ⊆ t := by
    obtain ⟨_, ⟨d, hd, rfl⟩, hc⟩ := hc t ht
    rcases hc with hc | hc
    · exact finSeqs_prefix_linear (hU.seq ht) hs' (hT.seq hd.1) hc (subset_snoc _ _)
    · exact .inr fun _ h ↦ hc (subset_snoc _ _ h)
  refine ⟨U, e, hU, hUT, ?_, hcomp, fun t ht hst ↦ ?_, hhit⟩
  · exact hU.tree.down _ (hLU ⟨d₀, hd₀, rfl⟩) s hs' (subset_snoc _ _)
  · by_cases hl : lh s + 1 ≤ lh t
    · exact hth t ht hl
    · obtain rfl := eq_of_lh hs' (hU.seq ht) hst (by omega)
      exact hasBig_mono h le_rfl fun d hd ↦ mem_nums_lab.mpr (hLU ⟨d, hd, rfl⟩)

/-- Being good is definable. -/
theorem definable_good (hMV : M ⊆ V) (h𝒟 : 𝒟 ∈ V) (hT : IsFat D V T) (k : ℕ) :
    Definable1 V fun s ↦ s ∈ T ∧ Good D V 𝒟 T k s := by
  have hTm := hT.mem
  have hw := definable_isFat (D := D) hMV
  have hβ := hMV D.β_mem
  have hkV : zfNat.{u} k ∈ V := zfNat_mem k
  have h : Definable1 V fun s ↦ s ∈ T ∧ ∃ U ∈ V, IsFat D V U ∧ U ⊆ T ∧ s ∈ U ∧
      (∀ t ∈ U, t ⊆ s ∨ s ⊆ t) ∧ (∀ t ∈ U, s ⊆ t → ∃ O ∈ V,
        ZFSet.pair (dom t) (ZFSet.pair (zfNat k) O) ∈ D.β ∧ ∀ d ∈ O, snoc t d ∈ U) ∧
      ∃ h ∈ ZFSet.omega.{u}, ∀ t ∈ U, h ⊆ dom t → subtreeAt U t ∈ 𝒟 := by
    zfdef [hw, definable_snoc, DefTerm.subtreeAt (.var _) (.var _)]
    exact fun a ha b hb ↦ snoc_mem_model a ha b hb
  refine h.of_iff fun ρ _ ↦ and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro ⟨U, hUm, hU, h₁, h₂, h₃, h₄, h, hh, h₅⟩
    obtain ⟨h, rfl⟩ := mem_omega_iff.mp hh
    exact ⟨U, h, hU, h₁, h₂, h₃, fun t ht hst ↦ (spl_iff hMV hU.tree ht).mpr (h₄ t ht hst),
      fun t ht hl ↦ h₅ t ht ((le_lh (hU.seq ht)).mpr hl)⟩
  · rintro ⟨U, h, hU, h₁, h₂, h₃, h₄, h₅⟩
    exact ⟨U, hU.mem, hU, h₁, h₂, h₃, fun t ht hst ↦ (spl_iff hMV hU.tree ht).mp (h₄ t ht hst), _,
      zfNat_mem_omega h, fun t ht hl ↦ h₅ t ht ((le_lh (hU.seq ht)).mp hl)⟩

/-- Above a node which is not good there is a fat tree without good nodes. -/
theorem exists_bad (hMV : M ⊆ V) (h𝒟 : 𝒟 ∈ V) (hT : IsFat D V T) (hs : s ∈ T)
    (hth : ∀ t ∈ T, s ⊆ t → Spl D (k + 1) T t) (hbad : ¬ Good D V 𝒟 T k s) :
    ∃ S, IsFat D V S ∧ S ⊆ T ∧ s ∈ S ∧ (∀ t ∈ S, t ⊆ s ∨ s ⊆ t) ∧
      ∀ t ∈ S, s ⊆ t → ¬ Good D V 𝒟 T k t := by
  have hTm := hT.mem
  have hsV := trans hTm hs
  have hs' := hT.seq hs
  have hg := definable_good hMV h𝒟 hT k
  let S := ZFSet.sep (fun t ↦ t ⊆ s ∨ (s ⊆ t ∧ ∀ v ∈ T, s ⊆ v → v ⊆ t →
    ¬ (v ∈ T ∧ Good D V 𝒟 T k v))) T
  have hS : S ∈ V := sep_mem_of_definable (by zfdef [hg]) hTm
  have hSi {t} : t ∈ S ↔ t ∈ T ∧ (t ⊆ s ∨ (s ⊆ t ∧ ∀ v ∈ T, s ⊆ v → v ⊆ t →
    ¬ (v ∈ T ∧ Good D V 𝒟 T k v))) := ZFSet.mem_sep
  have hST : S ⊆ T := fun _ h ↦ (hSi.mp h).1
  have hsS : s ∈ S := hSi.mpr ⟨hs, .inl fun _ h ↦ h⟩
  have hnot t (ht : t ∈ S) (hst : s ⊆ t) : ¬ Good D V 𝒟 T k t := by
    obtain ⟨htT, h | ⟨-, h⟩⟩ := hSi.mp ht
    · obtain rfl := eq_of_lh hs' (hT.seq htT) hst (lh_mono (hT.seq htT) hs' h)
      exact hbad
    · exact fun h' ↦ h t htT hst (fun _ h ↦ h) ⟨htT, h'⟩
  have hsucc {j : ℕ} {t} (ht : t ∈ S) (hst : s ⊆ t) (hkj : k ≤ j) (hj : Spl D (j + 1) T t) :
      Spl D j S t := by
    have htT := hST ht
    refine (hasBig_union (A := nums (lab S t)) (B := goodLab D V 𝒟 T k t) hj
      fun d hd ↦ ?_).resolve_right fun h ↦
        hnot t ht hst (good_of_succs hT htT (hasBig_mono h hkj subset_rfl))
    have hvT := mem_nums_lab.mp hd
    by_cases hgv : Good D V 𝒟 T k (snoc t (zfNat d))
    · exact .inr ⟨hvT, hgv⟩
    refine .inl (mem_nums_lab.mpr (hSi.mpr ⟨hvT, .inr ⟨fun _ h ↦ subset_snoc _ _ (hst h),
      fun w hw hsw hwv hg ↦ ?_⟩⟩))
    rcases (sub_snoc_iff (hT.seq hw) (hT.seq htT)).mp hwv with hwt | rfl
    · exact hnot t ht hst |> fun _ ↦ by
        rcases (hSi.mp ht).2 with h | ⟨-, h⟩
        · obtain rfl := eq_of_lh hs' (hT.seq hw) hsw
            ((lh_mono (hT.seq hw) (hT.seq htT) hwt).trans (lh_mono (hT.seq htT) hs' h))
          exact hbad hg.2
        · exact h w hw hsw hwt hg
    · exact hgv hg.2
  have hcomp t (ht : t ∈ S) : t ⊆ s ∨ s ⊆ t := (hSi.mp ht).2.imp id fun h ↦ h.1
  refine ⟨S, ⟨hS, ⟨fun _ h ↦ hT.tree.sub (hST h),
    hSi.mpr ⟨hT.tree.ne, .inl (ZFSet.empty_subset _)⟩, fun t ht v hv hvt ↦ ?_, fun t ht ↦ ?_⟩,
    fun j ↦ ?_⟩, hST, hsS, hcomp, hnot⟩
  · obtain ⟨htT, h⟩ := hSi.mp ht
    have hvT := hT.tree.down t htT v hv hvt
    refine hSi.mpr ⟨hvT, ?_⟩
    rcases h with h | ⟨hst, h⟩
    · exact .inl fun _ hx ↦ h (hvt hx)
    · exact (finSeqs_prefix_linear hv hs' (hT.seq htT) hvt hst).imp id fun hsv ↦
        ⟨hsv, fun w hw hsw hwv ↦ h w hw hsw fun _ hx ↦ hvt (hwv hx)⟩
  · by_cases hst : s ⊆ t
    · obtain ⟨d, hd⟩ := hasBig_nonempty (hsucc ht hst le_rfl (hth t (hST ht) hst))
      exact ⟨d, mem_nums_lab.mp hd⟩
    · obtain ⟨d, hd⟩ := (hT.tree.isTree_cone hs).next t (mem_subtreeAt.mpr ⟨hST ht, hcomp t ht⟩)
      obtain ⟨hdT, hc⟩ := mem_subtreeAt.mp hd
      refine ⟨d, hSi.mpr ⟨hdT, hc.imp id fun h ↦ ⟨h, fun w hw hsw hwt ↦ ?_⟩⟩⟩
      have hse := ((sub_snoc_iff hs' (hT.seq (hST ht))).mp h).resolve_left hst
      obtain rfl := eq_of_lh hs' (hT.seq hw) hsw (hse ▸ lh_mono (hT.seq hw) (hT.seq hdT) hwt)
      exact fun h ↦ hbad h.2
  · obtain ⟨m, hm⟩ := hT.big (max j k + 1)
    refine ⟨max m (lh s), fun t ht hl ↦
      (hsucc ht ?_ (le_max_right j k) (hm t (hST ht) (by omega))).mono (le_max_left _ _)⟩
    exact sub_of_comparable hs' (hT.seq (hST ht)) (hcomp t ht).symm (by omega)

/-- **Reduction.** If every fat subtree has long good nodes, then `𝒟` is met at a finite level
by a tree which agrees with the given one up to length `m`. -/
theorem exists_reduced (hMV : M ⊆ V) (h𝒟 : 𝒟 ∈ V) (hT : IsFat D V T)
    (hth : ∀ t ∈ T, m ≤ lh t → Spl D (k + 1) T t)
    (h : ∀ S, IsFat D V S → S ⊆ T → ∀ n, ∃ t ∈ S, n ≤ lh t ∧ Good D V 𝒟 T k t) :
    ∃ U h, Reduced D V 𝒟 T m k U h := by
  have hgood s (hs : s ∈ T) (hl : lh s = m) : Good D V 𝒟 T k s := by
    by_contra hbad
    obtain ⟨S, hS, hST, -, hc, hnot⟩ := exists_bad hMV h𝒟 hT hs (fun t ht hst ↦
      hth t ht (hl ▸ lh_mono (hT.seq hs) (hT.seq ht) hst)) hbad
    obtain ⟨t, ht, hlt, hg⟩ := h S hS hST (lh s)
    exact hnot t ht (sub_of_comparable (hT.seq hs) (hS.seq ht) (hc t ht).symm hlt) hg
  obtain ⟨U, e, hU, hUT, hLU, -, hth', hhit⟩ := exists_glue (n := m) (𝒟 := 𝒟) (k := k) hT
    (L := {s | s ∈ T ∧ lh s = m}) ((D.finite_level m).subset fun s hs ↦
      ⟨hT.tree.sub hs.1, hs.2⟩) (by
      obtain ⟨t, ht, -, hl⟩ := hT.tree.exists_above hT.tree.ne (n := m) (by rw [lh_empty]; omega)
      exact ⟨t, ht, hl⟩) (fun s hs ↦ hs.2) fun s hs ↦ hgood s hs.1 hs.2
  refine ⟨U, e, hU, hUT, fun t ht hl ↦ ?_, hth', hhit⟩
  obtain ⟨v, hv, htv, hlv⟩ := hT.tree.exists_above ht hl
  exact hU.tree.down v (hLU ⟨hv, hlv⟩) t (hT.seq ht) htv

/-- A set of fat trees which is dense and closed under smaller trees gives long good nodes. -/
theorem good_of_mem {a : ZFSet.{u}} (ha : IsFat D V a) (haT : a ⊆ T)
    (hopen : ∀ b, IsFat D V b → b ⊆ a → b ∈ 𝒟) (k n : ℕ) :
    ∃ t ∈ a, n ≤ lh t ∧ Good D V 𝒟 T k t := by
  obtain ⟨m, hm⟩ := ha.big k
  obtain ⟨t, ht, -, hl⟩ := ha.tree.exists_above ha.tree.ne (n := max m n) (by rw [lh_empty]; omega)
  have hw := ha.cone ht
  refine ⟨t, ht, by omega, subtreeAt a t, 0, hw, fun _ h ↦ haT (subtreeAt_subset h),
    mem_subtreeAt.mpr ⟨ht, .inl fun _ h ↦ h⟩, fun v hv ↦ (mem_subtreeAt.mp hv).2, fun v hv htv ↦ ?_,
    fun v hv _ ↦ hopen _ (hw.cone hv) fun _ h ↦ subtreeAt_subset (subtreeAt_subset h)⟩
  have := lh_mono (ha.seq ht) (hw.seq hv) htv
  exact (spl_cone htv).mpr (hm v (subtreeAt_subset hv) (by omega))

/-- **Decision.** A dense set of fat trees which is closed under smaller trees is met at a finite
level by a tree which agrees with the given one up to length `m`. -/
theorem exists_reduced_of_dense (hMV : M ⊆ V) (h𝒟 : 𝒟 ∈ V) (hT : IsFat D V T)
    (hth : ∀ t ∈ T, m ≤ lh t → Spl D (k + 1) T t)
    (hopen : ∀ a ∈ 𝒟, ∀ b, IsFat D V b → b ⊆ a → b ∈ 𝒟)
    (hdense : ∀ S, IsFat D V S → S ⊆ T → ∃ a ∈ 𝒟, IsFat D V a ∧ a ⊆ S) :
    ∃ U h, Reduced D V 𝒟 T m k U h :=
  exists_reduced hMV h𝒟 hT hth fun S hS hST n ↦ by
    obtain ⟨a, ha, haf, haS⟩ := hdense S hS hST
    obtain ⟨t, ht, h⟩ := good_of_mem haf (fun _ h ↦ hST (haS h)) (hopen a ha) k n
    exact ⟨t, haS ht, h⟩

end TopologyByExample.Forcing.PartitionLocalization
