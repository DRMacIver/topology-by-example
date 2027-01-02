/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Copy
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Ground
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Colours of reals over a homogeneous memory

Conditions have countable supports consisting of indices and labels, and automorphisms of the
memory act on them. A set read from the conditions at an index k and its memory, but not from
the memory alone, has colour k. We prove that a set read without k and also read at k is read
from the memory of k. Hence it has at most one colour.

If k remembers l, then a set read at both indices is read from their common part. So its colour
can be decided from the conditions at k alone.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V} {P : ForcingPoset V}
  {X E E' A A' C k l p q x y : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Any two countable sets of indices and labels can be moved into the memory and the labels of
an index outside a given fixed countable part. -/
def Movable (D : Memory V) : Prop :=
  ∀ {k s t h l : ZFSet.{u}}, k ∈ D.I → s ∈ V → s ⊆ D.I → IsCountableIn V s →
    t ∈ V → t ⊆ D.L → IsCountableIn V t → h ∈ V → h ⊆ D.I → IsCountableIn V h →
    l ∈ V → l ⊆ D.L → IsCountableIn V l → k ∉ s →
    ∃ e : Memory.Aut D, (∀ x ∈ s, e.i x = x) ∧ (∀ a ∈ t, e.b a = a) ∧
      (∀ x ∈ h, x ∉ s → D.rem k (e.i x)) ∧ ∀ a ∈ l, a ∉ t → D.label k (e.b a)

/-- Conditions with countable supports, on which the automorphisms of the memory act. -/
structure Supported (D : Memory V) (P : ForcingPoset V) where
  /-- The indices in the support of a condition. -/
  idx : ZFSet.{u} → ZFSet.{u}
  /-- The labels in the support of a condition. -/
  lab : ZFSet.{u} → ZFSet.{u}
  /-- The index supports are uniformly definable. -/
  def_idx : Definable2 V fun p x ↦ x ∈ idx p
  /-- The label supports are uniformly definable. -/
  def_lab : Definable2 V fun p a ↦ a ∈ lab p
  /-- Index supports consist of indices. -/
  idx_sub : ∀ p ∈ P.P, idx p ⊆ D.I
  /-- Label supports consist of labels. -/
  lab_sub : ∀ p ∈ P.P, lab p ⊆ D.L
  /-- Index supports are countable. -/
  idx_count : ∀ p ∈ P.P, IsCountableIn V (idx p)
  /-- Label supports are countable. -/
  lab_count : ∀ p ∈ P.P, IsCountableIn V (lab p)
  /-- The action on conditions. -/
  act : Memory.Aut D → Outer P
  /-- The index support is moved along. -/
  idx_act : ∀ e, ∀ p ∈ P.P, ∀ x, x ∈ idx ((act e).fn p) ↔ ∃ y ∈ idx p, e.i y = x
  /-- The label support is moved along. -/
  lab_act : ∀ e, ∀ p ∈ P.P, ∀ a, a ∈ lab ((act e).fn p) ↔ ∃ b ∈ lab p, e.b b = a
  /-- An automorphism fixing the support fixes the condition. -/
  fix : ∀ e, ∀ p ∈ P.P, (∀ x ∈ idx p, e.i x = x) → (∀ a ∈ lab p, e.b a = a) →
    (act e).fn p = p

namespace Supported

variable (S : Supported D P)

/-- The conditions supported in a set of indices and a set of labels. -/
def on (E A : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun p ↦ S.idx p ⊆ E ∧ S.lab p ⊆ A) P.P

theorem mem_on : p ∈ S.on E A ↔ p ∈ P.P ∧ S.idx p ⊆ E ∧ S.lab p ⊆ A := ZFSet.mem_sep

theorem on_mem (hE : E ∈ V) (hA : A ∈ V) : S.on E A ∈ V := by
  have hP := P.P_mem
  have hI := D.memI
  have hL := D.memL
  have h : S.on E A = ZFSet.sep (fun p ↦ (∀ x ∈ D.I, x ∈ S.idx p → x ∈ E) ∧
      ∀ a ∈ D.L, a ∈ S.lab p → a ∈ A) P.P := by
    ext p
    rw [S.mem_on, ZFSet.mem_sep]
    exact and_congr_right fun hp ↦ and_congr
      ⟨fun h x _ hx ↦ h hx, fun h x hx ↦ h x (S.idx_sub p hp hx) hx⟩
      ⟨fun h x _ hx ↦ h hx, fun h x hx ↦ h x (S.lab_sub p hp hx) hx⟩
  rw [h]
  exact sep_mem_of_definable (by zfdef [S.def_idx, S.def_lab]) hP

theorem on_mono (hE : E ⊆ E') (hA : A ⊆ A') : S.on E A ⊆ S.on E' A' := fun _ hp ↦
  have h := S.mem_on.1 hp
  S.mem_on.2 ⟨h.1, h.2.1.trans hE, h.2.2.trans hA⟩

/-- All indices supporting some condition of a set. -/
def allIdx (C : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun x ↦ ∃ p ∈ C, x ∈ S.idx p) D.I

/-- All labels supporting some condition of a set. -/
def allLab (C : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun a ↦ ∃ p ∈ C, a ∈ S.lab p) D.L

theorem allIdx_spec (hC : C ∈ V) (hCP : C ⊆ P.P) (hc : IsCountableIn V C) :
    S.allIdx C ∈ V ∧ S.allIdx C ⊆ D.I ∧ IsCountableIn V (S.allIdx C) ∧
      ∀ p ∈ C, S.idx p ⊆ S.allIdx C := by
  have hI := D.memI
  refine ⟨sep_mem_of_definable (by zfdef [S.def_idx]) hI, ZFSet.sep_subset,
    isCountableIn_biUnion hC hI hc S.def_idx fun p hp ↦ ?_,
    fun p hp x hx ↦ ZFSet.mem_sep.2 ⟨S.idx_sub p (hCP hp) hx, p, hp, hx⟩⟩
  rw [show ZFSet.sep (fun x ↦ x ∈ S.idx p) D.I = S.idx p from ZFSet.ext fun x ↦
    ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨S.idx_sub p (hCP hp) h, h⟩⟩]
  exact S.idx_count p (hCP hp)

theorem allLab_spec (hC : C ∈ V) (hCP : C ⊆ P.P) (hc : IsCountableIn V C) :
    S.allLab C ∈ V ∧ S.allLab C ⊆ D.L ∧ IsCountableIn V (S.allLab C) ∧
      ∀ p ∈ C, S.lab p ⊆ S.allLab C := by
  have hL := D.memL
  refine ⟨sep_mem_of_definable (by zfdef [S.def_lab]) hL, ZFSet.sep_subset,
    isCountableIn_biUnion hC hL hc S.def_lab fun p hp ↦ ?_,
    fun p hp x hx ↦ ZFSet.mem_sep.2 ⟨S.lab_sub p (hCP hp) hx, p, hp, hx⟩⟩
  rw [show ZFSet.sep (fun x ↦ x ∈ S.lab p) D.L = S.lab p from ZFSet.ext fun x ↦
    ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨S.lab_sub p (hCP hp) h, h⟩⟩]
  exact S.lab_count p (hCP hp)

/-! ### The two families of copies -/

/-- The indices at k: its memory and k itself. -/
def own (D : Memory V) (k : ZFSet.{u}) : ZFSet.{u} := insert k (D.memIndices k)

theorem own_mem (hk : k ∈ D.I) : own D k ∈ V :=
  insert_mem (trans D.memI hk) (D.memIndices_mem hk)

theorem memIndices_subset_own : D.memIndices k ⊆ own D k := fun _ h ↦
  ZFSet.mem_insert_of_mem _ h

/-- Copies which move only k. -/
theorem moves_out (h : Movable D) (hk : k ∈ D.I) :
    Moves P (S.on (D.I \ {k}) D.L) (S.on (own D k) (D.active k))
      (S.on (D.memIndices k) (D.active k)) := by
  intro C hC hCP hCc
  obtain ⟨hi, hiI, hic, his⟩ := S.allIdx_spec hC hCP hCc
  obtain ⟨hl, hlL, hlc, hls⟩ := S.allLab_spec hC hCP hCc
  have hkV := trans D.memI hk
  have hs : S.allIdx C \ {k} ∈ V := sdiff_mem hi (singleton_mem hkV)
  have hss : S.allIdx C \ {k} ⊆ S.allIdx C := fun _ h ↦ (ZFSet.mem_sdiff.1 h).1
  obtain ⟨e, hei, heb, hek, -⟩ := h hk hs (hss.trans hiI) (isCountableIn_of_subset hs hi hss hic)
    hl hlL hlc (singleton_mem hkV) (fun x hx ↦ ZFSet.mem_singleton.1 hx ▸ hk)
    (isCountableIn_singleton hkV) hl hlL hlc
    fun h ↦ (ZFSet.mem_sdiff.1 h).2 (ZFSet.mem_singleton.2 rfl)
  have hk' : D.rem k (e.i k) := hek k (ZFSet.mem_singleton.2 rfl)
    fun h ↦ (ZFSet.mem_sdiff.1 h).2 (ZFSet.mem_singleton.2 rfl)
  have hfix {x} (hx : x ∈ S.allIdx C) (hxk : x ≠ k) : e.i x = x :=
    hei x (ZFSet.mem_sdiff.2 ⟨hx, fun h ↦ hxk (ZFSet.mem_singleton.1 h)⟩)
  refine ⟨S.act e, fun q hq hqB ↦ ?_, fun q hq ↦ ?_, fun q hq hqF ↦ ?_⟩
  · refine S.fix e q (hCP hq) (fun x hx ↦ hfix (his q hq hx) ?_) fun a ha ↦ heb a (hls q hq ha)
    rintro rfl
    exact (ZFSet.mem_sdiff.1 ((S.mem_on.1 hqB).2.1 hx)).2 (ZFSet.mem_singleton.2 rfl)
  · have hqP := ((S.act e).mem q).2 (hCP hq)
    refine S.mem_on.2 ⟨hqP, fun x hx ↦ ZFSet.mem_sdiff.2 ⟨S.idx_sub _ hqP hx, fun hxk ↦ ?_⟩,
      S.lab_sub _ hqP⟩
    obtain rfl := ZFSet.mem_singleton.1 hxk
    obtain ⟨y, hy, hyx⟩ := (S.idx_act e q (hCP hq) x).1 hx
    by_cases hyk : y = x
    · subst hyk
      rw [hyx] at hk'
      exact D.irrefl _ hk'
    · exact hyk ((hfix (his q hq hy) hyk).symm.trans hyx)
  · have hqP := ((S.act e).mem q).2 (hCP hq)
    refine S.mem_on.2 ⟨hqP, fun x hx ↦ ?_, fun a ha ↦ ?_⟩
    · obtain ⟨y, hy, rfl⟩ := (S.idx_act e q (hCP hq) x).1 hx
      rcases ZFSet.mem_insert_iff.1 ((S.mem_on.1 hqF).2.1 hy) with rfl | hy'
      · exact D.mem_memIndices.2 ⟨(e.i_mem y).2 hk, hk'⟩
      · rw [hfix (his q hq hy) fun h ↦ D.irrefl k (h ▸ (D.mem_memIndices.1 hy').2)]
        exact hy'
    · obtain ⟨b, hb, rfl⟩ := (S.lab_act e q (hCP hq) a).1 ha
      rw [heb b (hls q hq hb)]
      exact (S.mem_on.1 hqF).2.2 hb

/-- Copies into the memory of k which fix one remembered index l. Here E is a set of indices
preserved by the automorphisms fixing l. -/
theorem moves_in (h : Movable D) (hk : k ∈ D.I) (hl : l ∈ D.memIndices k)
    (hEe : ∀ e : Memory.Aut D, e.i l = l → ∀ x ∈ E, x ∈ D.I → e.i x ∈ E) :
    Moves P (S.on (D.memIndices k) (D.active k)) (S.on E (D.active l))
      (S.on (E ∩ D.memIndices k) (D.active l ∩ D.active k)) := by
  intro C hC hCP hCc
  obtain ⟨hi, hiI, hic, his⟩ := S.allIdx_spec hC hCP hCc
  obtain ⟨hb, hbL, hbc, hbs⟩ := S.allLab_spec hC hCP hCc
  have hR := D.memIndices_mem hk
  have hA := D.active_mem hk
  obtain ⟨hlI, hkl⟩ := D.mem_memIndices.1 hl
  have hlV := trans D.memI hlI
  let s := insert l (S.allIdx C ∩ D.memIndices k)
  have hin : S.allIdx C ∩ D.memIndices k ∈ V := inter_mem hi hR
  have hs : s ∈ V := insert_mem hlV hin
  have hsR : s ⊆ D.memIndices k := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.1 hx with rfl | hx
    · exact hl
    · exact (ZFSet.mem_inter.1 hx).2
  have hsI : s ⊆ D.I := fun x hx ↦ (D.mem_memIndices.1 (hsR hx)).1
  have ht : S.allLab C ∩ D.active k ∈ V := inter_mem hb hA
  obtain ⟨e, hei, heb, hek, hea⟩ := h hk hs hsI
    (isCountableIn_insert hlV hin (isCountableIn_of_subset hin hi
      (fun _ h ↦ (ZFSet.mem_inter.1 h).1) hic))
    ht (fun _ h ↦ hbL (ZFSet.mem_inter.1 h).1)
    (isCountableIn_of_subset ht hb (fun _ h ↦ (ZFSet.mem_inter.1 h).1) hbc)
    hi hiI hic hb hbL hbc fun h ↦ D.irrefl k (D.mem_memIndices.1 (hsR h)).2
  have hel : e.i l = l := hei l (ZFSet.mem_insert _ _)
  have hiR {x} (hx : x ∈ S.allIdx C) : e.i x ∈ D.memIndices k := by
    by_cases hxs : x ∈ s
    · rw [hei x hxs]
      exact hsR hxs
    · exact D.mem_memIndices.2 ⟨(e.i_mem x).2 (hiI hx), hek x hx hxs⟩
  have hbR {a} (ha : a ∈ S.allLab C) : e.b a ∈ D.active k := by
    by_cases hat : a ∈ S.allLab C ∩ D.active k
    · rw [heb a hat]
      exact (ZFSet.mem_inter.1 hat).2
    · exact D.mem_active.2 ⟨(e.b_mem a).2 (hbL ha), hea a ha hat⟩
  have hon {q} (hq : q ∈ C) : (S.act e).fn q ∈ S.on (D.memIndices k) (D.active k) := by
    refine S.mem_on.2 ⟨((S.act e).mem q).2 (hCP hq), fun x hx ↦ ?_, fun a ha ↦ ?_⟩
    · obtain ⟨y, hy, rfl⟩ := (S.idx_act e q (hCP hq) x).1 hx
      exact hiR (his q hq hy)
    · obtain ⟨b, hb', rfl⟩ := (S.lab_act e q (hCP hq) a).1 ha
      exact hbR (hbs q hq hb')
  refine ⟨S.act e, fun q hq hqB ↦ ?_, fun q hq ↦ hon hq, fun q hq hqF ↦ ?_⟩
  · obtain ⟨-, h₁, h₂⟩ := S.mem_on.1 hqB
    exact S.fix e q (hCP hq)
      (fun x hx ↦ hei x (ZFSet.mem_insert_of_mem _ (ZFSet.mem_inter.2 ⟨his q hq hx, h₁ hx⟩)))
      fun a ha ↦ heb a (ZFSet.mem_inter.2 ⟨hbs q hq ha, h₂ ha⟩)
  · obtain ⟨hqP, h₁, h₂⟩ := S.mem_on.1 (hon hq)
    obtain ⟨-, h₃, h₄⟩ := S.mem_on.1 hqF
    refine S.mem_on.2 ⟨hqP, fun x hx ↦ ZFSet.mem_inter.2 ⟨?_, h₁ hx⟩,
      fun a ha ↦ ZFSet.mem_inter.2 ⟨?_, h₂ ha⟩⟩
    · obtain ⟨y, hy, rfl⟩ := (S.idx_act e q (hCP hq) x).1 hx
      exact hEe e hel y (h₃ hy) (hiI (his q hq hy))
    · obtain ⟨b, hb', rfl⟩ := (S.lab_act e q (hCP hq) a).1 ha
      obtain ⟨hbL', hlb⟩ := D.mem_active.1 (h₄ hb')
      refine D.mem_active.2 ⟨(e.b_mem b).2 hbL', ?_⟩
      have h := (e.label hlI hbL').2 hlb
      rwa [hel] at h

theorem memIndices_invariant (hl : l ∈ D.I) (e : Memory.Aut D) (he : e.i l = l) :
    ∀ x ∈ D.memIndices l, x ∈ D.I → e.i x ∈ D.memIndices l := by
  intro x hx hxI
  refine D.mem_memIndices.2 ⟨(e.i_mem x).2 hxI, ?_⟩
  have h := (e.rem hl hxI).2 (D.mem_memIndices.1 hx).2
  rwa [he] at h

theorem own_invariant (hl : l ∈ D.I) (e : Memory.Aut D) (he : e.i l = l) :
    ∀ x ∈ own D l, x ∈ D.I → e.i x ∈ own D l := by
  intro x hx hxI
  rcases ZFSet.mem_insert_iff.1 hx with rfl | hx
  · rw [he]
    exact ZFSet.mem_insert _ _
  · exact memIndices_subset_own (memIndices_invariant hl e he x hx hxI)

/-! ### Colours -/

/-- The sets read from the conditions at k. -/
def at_ (X : ZFSet.{u}) (G : Set ZFSet.{u}) (k : ZFSet.{u}) : Set ZFSet.{u} :=
  Rd P X G (S.on (own D k) (D.active k))

/-- The sets read from the conditions in the memory of k. -/
def past (X : ZFSet.{u}) (G : Set ZFSet.{u}) (k : ZFSet.{u}) : Set ZFSet.{u} :=
  Rd P X G (S.on (D.memIndices k) (D.active k))

/-- The sets of colour k. -/
def color (X : ZFSet.{u}) (G : Set ZFSet.{u}) (k : ZFSet.{u}) : Set ZFSet.{u} :=
  S.at_ X G k \ S.past X G k

theorem past_subset_at : S.past X G k ⊆ S.at_ X G k :=
  Rd.mono (S.on_mono memIndices_subset_own fun _ h ↦ h)

variable {S}

/-- A set read without using k, and also read at k, is read in the memory of k. -/
theorem mem_past (h : Movable D) (hc : HasCCC V P) (hX : X ∈ V) (hG : IsGeneric P G)
    (hk : k ∈ D.I) (hkE : k ∉ E) (hy : y ∈ Rd P X G (S.on E A)) (hyk : y ∈ S.at_ X G k) :
    y ∈ S.past X G k := by
  refine (S.moves_out h hk).localize hc hX
    (S.on_mem (sdiff_mem D.memI (singleton_mem (trans D.memI hk))) D.memL)
    (S.on_mem (D.memIndices_mem hk) (D.active_mem hk)) hG (Rd.mono (fun p hp ↦ ?_) hy) hyk
  obtain ⟨hpP, hpE, -⟩ := S.mem_on.1 hp
  refine S.mem_on.2 ⟨hpP, fun x hx ↦ ZFSet.mem_sdiff.2 ⟨S.idx_sub p hpP hx, fun hxk ↦ ?_⟩,
    S.lab_sub p hpP⟩
  exact hkE (ZFSet.mem_singleton.1 hxk ▸ hpE hx)

/-- An index outside the own part of k gives no colour to the sets read at k. -/
theorem color_disjoint_at (h : Movable D) (hc : HasCCC V P) (hX : X ∈ V) (hG : IsGeneric P G)
    (hl : l ∈ D.I) (hlk : l ∉ own D k) : Disjoint (S.at_ X G k) (S.color X G l) :=
  Set.disjoint_left.2 fun _ hy hyl ↦ hyl.2 (mem_past h hc hX hG hl hlk hy hyl.1)

/-- A set has at most one colour. -/
theorem color_disjoint (h : Movable D) (hc : HasCCC V P) (hX : X ∈ V) (hG : IsGeneric P G)
    (hk : k ∈ D.I) (hl : l ∈ D.I) (hkl : k ≠ l) :
    Disjoint (S.color X G k) (S.color X G l) := by
  by_cases hlk : l ∈ own D k
  · have hr := (D.mem_memIndices.1
      ((ZFSet.mem_insert_iff.1 hlk).resolve_left hkl.symm)).2
    have hkl' : k ∉ own D l := fun hm ↦ D.asymm _ _ hr
      (D.mem_memIndices.1 ((ZFSet.mem_insert_iff.1 hm).resolve_left hkl)).2
    exact ((color_disjoint_at h hc hX hG hk hkl').mono_left fun _ h ↦ h.1).symm
  · exact (color_disjoint_at h hc hX hG hl hlk).mono_left fun _ h ↦ h.1

/-- Suppose k remembers l. A set read at both indices is read from their common part. -/
theorem mem_inter_own (h : Movable D) (hc : HasCCC V P) (hX : X ∈ V) (hG : IsGeneric P G)
    (hk : k ∈ D.I) (hl : l ∈ D.memIndices k) (hyk : y ∈ S.at_ X G k) (hyl : y ∈ S.at_ X G l) :
    y ∈ Rd P X G (S.on (own D l ∩ D.memIndices k) (D.active l ∩ D.active k)) := by
  obtain ⟨hlI, hkl⟩ := D.mem_memIndices.1 hl
  have hk' : k ∉ own D l := fun hm ↦ by
    rcases ZFSet.mem_insert_iff.1 hm with rfl | hm
    · exact D.irrefl _ hkl
    · exact D.asymm _ _ hkl (D.mem_memIndices.1 hm).2
  exact (S.moves_in h hk hl (own_invariant hlI)).localize hc hX
    (S.on_mem (D.memIndices_mem hk) (D.active_mem hk))
    (S.on_mem (inter_mem (own_mem hlI) (D.memIndices_mem hk))
      (inter_mem (D.active_mem hlI) (D.active_mem hk))) hG
    (mem_past h hc hX hG hk hk' hyl hyk) hyl

/-- Suppose k remembers l. A set read at k and in the memory of l is read from the common part
of the two memories. -/
theorem mem_inter_memory (h : Movable D) (hc : HasCCC V P) (hX : X ∈ V) (hG : IsGeneric P G)
    (hk : k ∈ D.I) (hl : l ∈ D.memIndices k) (hyk : y ∈ S.at_ X G k) (hyl : y ∈ S.past X G l) :
    y ∈ Rd P X G (S.on (D.memIndices l ∩ D.memIndices k) (D.active l ∩ D.active k)) := by
  obtain ⟨hlI, hkl⟩ := D.mem_memIndices.1 hl
  have hk' : k ∉ D.memIndices l := fun hm ↦ D.asymm _ _ hkl (D.mem_memIndices.1 hm).2
  exact (S.moves_in h hk hl (memIndices_invariant hlI)).localize hc hX
    (S.on_mem (D.memIndices_mem hk) (D.active_mem hk))
    (S.on_mem (inter_mem (D.memIndices_mem hlI) (D.memIndices_mem hk))
      (inter_mem (D.active_mem hlI) (D.active_mem hk))) hG
    (mem_past h hc hX hG hk hk' hyl hyk) hyl

/-- The colour of a remembered index, restricted to the sets read at k, only depends on the
conditions in the memory of k. -/
theorem color_inter_at (h : Movable D) (hc : HasCCC V P) (hX : X ∈ V) (hG : IsGeneric P G)
    (hk : k ∈ D.I) (hl : l ∈ D.memIndices k) :
    S.color X G l ∩ S.at_ X G k =
      Rd P X G (S.on (own D l ∩ D.memIndices k) (D.active l ∩ D.active k)) \
        Rd P X G (S.on (D.memIndices l ∩ D.memIndices k) (D.active l ∩ D.active k)) := by
  have hi {a b : ZFSet.{u}} : a ∩ b ⊆ a := fun _ h ↦ (ZFSet.mem_inter.1 h).1
  have hi' {a b : ZFSet.{u}} : a ∩ b ⊆ b := fun _ h ↦ (ZFSet.mem_inter.1 h).2
  ext y
  constructor
  · rintro ⟨⟨hyl, hyn⟩, hyk⟩
    exact ⟨mem_inter_own h hc hX hG hk hl hyk hyl, fun hm ↦
      hyn (Rd.mono (S.on_mono hi hi) hm)⟩
  · rintro ⟨hy, hyn⟩
    have hyk : y ∈ S.at_ X G k := Rd.mono (S.on_mono (hi'.trans memIndices_subset_own) hi') hy
    exact ⟨⟨Rd.mono (S.on_mono hi hi) hy, fun hm ↦
      hyn (mem_inter_memory h hc hX hG hk hl hyk hm)⟩, hyk⟩

end Supported

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
