/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CSigma.FrameRows

/-!
# The retained profiles form a proper 2-equable sub-dcpo

For a coordinate system on a countable complete lattice `A`, the retained set of
`WithBot (Profile A)` (the bottom, the markers and the private rows of retained endpoints) is
closed under directed suprema, has directed lifting and is dense (`isTwoEquable_retained`), and
has no greatest element (`retained_no_top`). These are Chen and He's Theorem 6.7,
Proposition 6.8 and Proposition 6.10 (*Cσ-unique dcpos: intrinsic characterizations and
counterexamples*, arXiv:2609.40191, preprint). Consequently the complete lattice
`WithBot (Profile A)` and the dcpo of retained points have isomorphic lattices of Scott-closed
sets but are not order-isomorphic (`not_zhaoCompleteLatticeCSigmaDetermined`; Chen–He,
Theorem 6.11).

Departures from Chen–He's proofs. Instead of reducing directed sets to increasing cofinal
sequences (which needs countability of the ambient lattice), closure under directed suprema
restricts a directed set to the part above one of its profiles, where all supports lie in one
finite set, and uses `exists_cofinal_fiber` to find a cofinal part with a single certificate; a
cofinal part of private rows of one key either has a greatest element or reaches arbitrarily high
levels. Directed lifting likewise takes `H` to be the support of one profile of the directed set
and uses compactness coordinatewise. Density is proved in the form (SD) from Chen–He's
bridge-density witnesses `v_n ≤ c_n ≤ a`.

The arXiv version of Chen–He (v1) was read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.CSigma

open Profile TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp0221

variable {A : Type} [CompleteLattice A]

/-- A monotone sequence of profiles whose coordinates increase to those of `a`, restricted to a
set reaching arbitrarily far along it, has least upper bound `a`. -/
theorem isLUB_of_seq {g : ℕ → Profile A} (hg : Monotone g) {a : Profile A}
    (ha : ∀ i, ⨆ n, (g n).val i = a.val i) {S : Set (WithBot (Profile A))}
    (h1 : ∀ y ∈ S, ∃ n, y = ↑(g n)) (h2 : ∀ n, ∃ m, n ≤ m ∧ (↑(g m) : WithBot _) ∈ S) :
    IsLUB S (a : WithBot (Profile A)) := by
  constructor
  · intro y hy
    obtain ⟨n, rfl⟩ := h1 y hy
    exact WithBot.coe_le_coe.2 fun i ↦ ha i ▸ le_iSup (fun n ↦ (g n).val i) n
  · intro u hu
    obtain ⟨m, -, hm⟩ := h2 0
    induction u using WithBot.recBotCoe with
    | bot => exact absurd (hu hm) (WithBot.not_coe_le_bot _)
    | coe w =>
      refine WithBot.coe_le_coe.2 fun i ↦ (ha i).symm.le.trans (iSup_le fun n ↦ ?_)
      obtain ⟨m, hnm, hm⟩ := h2 n
      exact (hg hnm i).trans (WithBot.coe_le_coe.1 (hu hm) i)

/-- The profiles of a directed set form a directed set. -/
theorem directedOn_profs {E : Set (WithBot (Profile A))} (hE : DirectedOn (· ≤ ·) E) :
    DirectedOn (· ≤ ·) (profs E) := by
  intro f hf g hg
  obtain ⟨z, hz, hfz, hgz⟩ := hE _ hf _ hg
  induction z using WithBot.recBotCoe with
  | bot => exact absurd hfz (WithBot.not_coe_le_bot _)
  | coe w => exact ⟨w, hz, WithBot.coe_le_coe.1 hfz, WithBot.coe_le_coe.1 hgz⟩

/-- A point above a profile is a profile. -/
theorem exists_eq_coe_of_le {f : Profile A} {y : WithBot (Profile A)} (h : (f : WithBot _) ≤ y) :
    ∃ w : Profile A, y = ↑w ∧ f ≤ w := by
  induction y using WithBot.recBotCoe with
  | bot => exact absurd h (WithBot.not_coe_le_bot _)
  | coe w => exact ⟨w, rfl, WithBot.coe_le_coe.1 h⟩

namespace CoordSystem

variable (C : CoordSystem A) [Countable A]

/-- The marker profile with value `e i` at `r` and `⊤` elsewhere is retained. -/
theorem ret_single (r i : ℕ) : C.Ret (single r (C.e i)) :=
  .marker r i (by simp [single_val])

/-- **Chen–He, Theorem 6.7.** The retained set is closed under directed suprema. -/
theorem dirSupClosed_retained : DirSupClosed C.retained := by
  intro d hdP hne hdir x hx
  induction x using WithBot.recBotCoe with
  | bot => exact C.bot_mem_retained
  | coe p =>
  rw [C.coe_mem_retained]
  obtain ⟨a₀, ha₀⟩ := profs_nonempty_of_isLUB hx
  -- restrict to the part of `d` above `a₀`
  let d' := d ∩ Ici (a₀ : WithBot (Profile A))
  have hd'd : d' ⊆ d := inter_subset_left
  have hcof : ∀ b ∈ d, ∃ c ∈ d', b ≤ c := fun b hb ↦ by
    obtain ⟨c, hc, hac, hbc⟩ := hdir _ ha₀ b hb
    exact ⟨c, ⟨hc, hac⟩, hbc⟩
  have hdir' : DirectedOn (· ≤ ·) d' := DirectedOn.of_cofinal hdir hd'd hcof
  have hne' : d'.Nonempty := ⟨_, ha₀, mem_Ici.2 le_rfl⟩
  have hx' : IsLUB d' ↑p := (isLUB_iff_of_cofinal hd'd hcof).2 hx
  have hd'P : ∀ y ∈ d', ∃ f : Profile A, y = ↑f ∧ a₀ ≤ f ∧ C.Ret f := fun y hy ↦ by
    obtain ⟨f, rfl, hf⟩ := exists_eq_coe_of_le hy.2
    exact ⟨f, rfl, hf, C.coe_mem_retained.1 (hdP hy.1)⟩
  -- one certificate is cofinal
  classical
  let S : Finset (Bool × ℕ) := Finset.univ ×ˢ a₀.property.toFinset
  have hS : ∀ y ∈ d', C.cert y ∈ S := fun y hy ↦ by
    obtain ⟨f, rfl, hf, hfR⟩ := hd'P y hy
    exact Finset.mem_product.2 ⟨Finset.mem_univ _,
      a₀.property.mem_toFinset.2 (supp_anti hf (C.cert_spec hfR).1)⟩
  obtain ⟨c, hc⟩ := exists_cofinal_fiber hdir' hne' C.cert S hS
  let D := {y ∈ d' | C.cert y = c}
  have hDd' : D ⊆ d' := fun _ h ↦ h.1
  have hcofD : ∀ y ∈ d', ∃ z ∈ D, y ≤ z := fun y hy ↦ by
    obtain ⟨b, hb, hbc, hyb⟩ := hc y hy
    exact ⟨b, ⟨hb, hbc⟩, hyb⟩
  have hdirD : DirectedOn (· ≤ ·) D := DirectedOn.of_cofinal hdir' hDd' hcofD
  have hxD : IsLUB D ↑p := (isLUB_iff_of_cofinal hDd' hcofD).2 hx'
  obtain ⟨y₀, hy₀⟩ : D.Nonempty := by
    obtain ⟨z, hz, -⟩ := hcofD _ hne'.some_mem
    exact ⟨z, hz⟩
  obtain ⟨b, s⟩ := c
  cases b with
  | true =>
    -- marker case: one marker value at `s` throughout `D`
    have hmark : ∀ y ∈ D, ∃ f : Profile A, y = ↑f ∧ ∃ i, f.val s = C.e i := fun y hy ↦ by
      obtain ⟨f, rfl, -, hfR⟩ := hd'P y (hDd' hy)
      have hcert : C.cert f = (true, s) := hy.2
      obtain ⟨i, hi⟩ := (C.cert_spec hfR).2.1 (by rw [hcert])
      rw [hcert] at hi
      exact ⟨f, rfl, i, hi⟩
    obtain ⟨f₀, rfl, i₀, hi₀⟩ := hmark y₀ hy₀
    have hall : ∀ f : Profile A, (f : WithBot _) ∈ D → f.val s = C.e i₀ := by
      intro f hf
      obtain ⟨z, hz, hfz, h0z⟩ := hdirD _ hf _ hy₀
      obtain ⟨g, rfl, j, hj⟩ := hmark z hz
      obtain ⟨f', hf', i, hi⟩ := hmark _ hf
      obtain rfl := WithBot.coe_inj.1 hf'
      have h1 := WithBot.coe_le_coe.1 hfz s
      have h2 := WithBot.coe_le_coe.1 h0z s
      rw [hi, hj] at h1
      rw [hi₀, hj] at h2
      rw [hi, C.e_anti _ _ h1, ← C.e_anti _ _ h2]
    refine .marker s i₀ ?_
    rw [eq_iSup_of_isLUB hxD s]
    refine le_antisymm (iSup₂_le fun f hf ↦ (hall f hf).le) ?_
    exact (hi₀.symm.le).trans (le_iSup₂ (f := fun (f : Profile A) (_ : f ∈ profs D) ↦ f.val s)
      f₀ hy₀)
  | false =>
    -- row case: all of `D` lies on the rows of one key
    have hrow : ∀ y ∈ D, ∃ k n, priv k = s ∧ y = ↑(C.row k n) ∧ C.Ret k.1 := fun y hy ↦ by
      obtain ⟨f, rfl, -, hfR⟩ := hd'P y (hDd' hy)
      have hcert : C.cert f = (false, s) := hy.2
      obtain ⟨k, n, hk, rfl, hkR⟩ := (C.cert_spec hfR).2.2 (by rw [hcert])
      rw [hcert] at hk
      exact ⟨k, n, hk, rfl, hkR⟩
    obtain ⟨κ, -, hκ, -, hκR⟩ := hrow y₀ hy₀
    have hD : ∀ y ∈ D, ∃ n, y = ↑(C.row κ n) := fun y hy ↦ by
      obtain ⟨k, n, hk, rfl, -⟩ := hrow y hy
      obtain rfl := priv_injective (hk.trans hκ.symm)
      exact ⟨n, rfl⟩
    let N := {n | (↑(C.row κ n) : WithBot (Profile A)) ∈ D}
    have hNne : N.Nonempty := by
      obtain ⟨n, hn⟩ := hD y₀ hy₀
      exact ⟨n, show _ ∈ D from hn ▸ hy₀⟩
    by_cases hb : BddAbove N
    · -- a greatest row
      have hm : sSup N ∈ N := Nat.sSup_mem hNne hb
      have hgr : IsGreatest D ↑(C.row κ (sSup N)) := ⟨hm, fun y hy ↦ by
        obtain ⟨n, rfl⟩ := hD y hy
        exact WithBot.coe_le_coe.2 (C.row_mono κ (le_csSup hb hy))⟩
      rw [WithBot.coe_inj.1 (hxD.unique hgr.isLUB)]
      exact .row κ hκR _
    · -- the rows reach arbitrarily high levels
      rw [not_bddAbove_iff] at hb
      have hlub : IsLUB D ↑κ.1 := isLUB_of_seq (C.row_mono κ) (C.iSup_row κ) hD fun n ↦ by
        obtain ⟨m, hm, hnm⟩ := hb n
        exact ⟨m, hnm.le, hm⟩
      rw [WithBot.coe_inj.1 (hxD.unique hlub)]
      exact hκR

/-- **Chen–He, Proposition 6.8 (directed lifting).** -/
theorem lifting_retained (E : Set (WithBot (Profile A))) (hne : E.Nonempty)
    (hdir : DirectedOn (· ≤ ·) E) (x : WithBot (Profile A)) (hx : IsLUB E x)
    (p : WithBot (Profile A)) (hp : p ∈ C.retained) (hpx : p ≤ x) :
    ∃ B ⊆ C.retained, B.Nonempty ∧ DirectedOn (· ≤ ·) B ∧ IsLUB B p ∧
      ∀ b ∈ B, ∃ e ∈ E, b ≤ e := by
  induction p using WithBot.recBotCoe with
  | bot =>
    obtain ⟨e, he⟩ := hne
    exact ⟨{⊥}, by simpa using C.bot_mem_retained, singleton_nonempty _,
      directedOn_singleton _, isLUB_singleton, fun b hb ↦ ⟨e, he, by rw [hb]; exact bot_le⟩⟩
  | coe q =>
  rw [C.coe_mem_retained] at hp
  obtain ⟨a, rfl, hqa⟩ := exists_eq_coe_of_le hpx
  obtain ⟨y₀, hy₀⟩ := profs_nonempty_of_isLUB hx
  classical
  let κ : Key A := (q, y₀.property.toFinset)
  refine ⟨range fun n ↦ (↑(C.row κ n) : WithBot (Profile A)), ?_, range_nonempty _,
    directedOn_range.2 (WithBot.coe_mono.comp (C.row_mono κ)).directed_le,
    isLUB_of_seq (C.row_mono κ) (C.iSup_row κ) (fun y ⟨n, hn⟩ ↦ ⟨n, hn.symm⟩)
      fun n ↦ ⟨n, le_rfl, mem_range_self n⟩, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact C.coe_mem_retained.2 (.row κ hp n)
  rintro _ ⟨n, rfl⟩
  -- for each coordinate of `H`, a profile of `E` above the row there
  have hcoord : ∀ s ∈ κ.2, ∃ z ∈ E, ∃ w : Profile A, z = ↑w ∧ a.val s ⊓ C.t n ≤ w.val s := by
    intro s _
    obtain ⟨_, ⟨w, hw, rfl⟩, hle⟩ := C.compact n (a.val s ⊓ C.t n) inf_le_right
      ((fun f : Profile A ↦ f.val s) '' profs E) (a.val s) (Nonempty.image _ ⟨y₀, hy₀⟩)
      ((directedOn_profs hdir).mono_comp fun f g h ↦ le_iff.1 h s) (isLUB_coord hx s) inf_le_left
    exact ⟨_, hw, w, rfl, hle⟩
  choose! zf hzE hzw using hcoord
  obtain ⟨u, huE, hu⟩ := DirectedOn.exists_ub_finset hdir ⟨_, hy₀⟩
    (insert (y₀ : WithBot (Profile A)) (κ.2.image zf)) fun z hz ↦ by
      rcases Finset.mem_insert.1 hz with rfl | hz
      · exact hy₀
      · obtain ⟨s, hs, rfl⟩ := Finset.mem_image.1 hz
        exact hzE s hs
  obtain ⟨w, rfl, hyw⟩ := exists_eq_coe_of_le (hu _ (Finset.mem_insert_self _ _))
  refine ⟨_, huE, WithBot.coe_le_coe.2 fun s ↦ ?_⟩
  by_cases hs : s ∈ κ.2
  · obtain ⟨w', hw', hle⟩ := hzw s hs
    have hw'w : w' ≤ w := WithBot.coe_le_coe.1
      (hw' ▸ hu _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem zf hs)))
    rw [C.row_of_mem κ n hs]
    exact (inf_le_inf_right _ (le_iff.1 hqa s)).trans (hle.trans (hw'w s))
  · have : y₀.val s = ⊤ := by
      by_contra h
      exact hs (y₀.property.mem_toFinset.2 h)
    exact le_top.trans (this ▸ hyw s)

/-- **Chen–He, Proposition 6.8 (density).** A Scott-closed set containing the retained points
below `x` contains `x`; the witnesses are Chen–He's bridge-density sequences. -/
theorem dense_retained (x : WithBot (Profile A)) (G : Set (WithBot (Profile A)))
    (hG : ScottClosed G) (hP : ∀ p ∈ C.retained, p ≤ x → p ∈ G) : x ∈ G := by
  induction x using WithBot.recBotCoe with
  | bot => exact hP ⊥ C.bot_mem_retained le_rfl
  | coe a =>
  let r := priv ((a, ∅) : Key A)
  have har : a.val r = ⊤ := val_priv ((a, ∅) : Key A)
  have hc : ∀ n, (↑(a.update r (C.e n)) : WithBot (Profile A)) ∈ G := fun n ↦
    hP _ (C.coe_mem_retained.2 (.marker r n (by simp [update_val])))
      (WithBot.coe_le_coe.2 fun s ↦ by
        by_cases hs : s = r
        · subst hs; rw [har]; exact le_top
        · rw [update_val, Function.update_of_ne hs])
  have hv : ∀ n, (↑(a.update r (C.t n)) : WithBot (Profile A)) ∈ G := fun n ↦
    hG.1 (WithBot.coe_le_coe.2 fun s ↦ by
      by_cases hs : s = r
      · subst hs; simp only [update_val, Function.update_self]; exact C.t_le_e n
      · rw [update_val, update_val, Function.update_of_ne hs, Function.update_of_ne hs])
      (hc n)
  have hmono : Monotone fun n ↦ a.update r (C.t n) := fun n m hnm s ↦ by
    by_cases hs : s = r
    · subst hs; simp only [update_val, Function.update_self]; exact C.t_mono hnm
    · rw [update_val, update_val, Function.update_of_ne hs, Function.update_of_ne hs]
  refine hG.2 (by rintro _ ⟨n, rfl⟩; exact hv n) (range_nonempty _)
    (directedOn_range.2 (WithBot.coe_mono.comp hmono).directed_le)
    (isLUB_of_seq hmono (fun s ↦ ?_) (fun y ⟨n, hn⟩ ↦ ⟨n, hn.symm⟩)
      fun n ↦ ⟨n, le_rfl, mem_range_self n⟩)
  by_cases hs : s = r
  · subst hs; simp only [update_val, Function.update_self, C.iSup_t, har]
  · simp only [update_val, Function.update_of_ne hs, iSup_const]

/-- The retained set satisfies the hypotheses of Chen–He's Proposition 3.4. -/
theorem isTwoEquable_retained : IsTwoEquable C.retained :=
  ⟨C.dirSupClosed_retained, C.lifting_retained, C.dense_retained⟩

/-- **Chen–He, Proposition 6.10.** The retained dcpo has no greatest element. -/
theorem retained_no_top (q : C.retained) : ∃ q' : C.retained, ¬ q' ≤ q := by
  obtain ⟨x, hx⟩ := q
  induction x using WithBot.recBotCoe with
  | bot =>
    exact ⟨⟨_, C.coe_mem_retained.2 (C.ret_single 0 0)⟩, WithBot.not_coe_le_bot _⟩
  | coe f =>
    obtain ⟨s, hs⟩ := (C.coe_mem_retained.1 hx).exists_ne_top
    refine ⟨⟨_, C.coe_mem_retained.2 (C.ret_single (s + 1) 0)⟩, fun h ↦ hs ?_⟩
    have := WithBot.coe_le_coe.1 (show (_ : WithBot (Profile A)) ≤ _ from h) s
    have hne : s ≠ s + 1 := (Nat.succ_ne_self s).symm
    simp only [single_val, hne, ↓reduceIte] at this
    exact top_le_iff.1 this

end CoordSystem

/-- **Chen–He, Theorem 6.11.** Any coordinate system on a countable complete lattice yields a
complete lattice that is not `C_σ`-determined. -/
theorem not_zhaoCompleteLatticeCSigmaDetermined (C : CoordSystem A) [Countable A] :
    ¬ ZhaoCompleteLatticeCSigmaDetermined := by
  intro hZ
  obtain ⟨hD, hdet⟩ := hZ (WithBot (Profile A))
  obtain ⟨hQ, hiso⟩ := isDcpo_and_areScottClosedIso hD C.isTwoEquable_retained
  exact not_arePosetIso_of_top (t := (⊤ : WithBot (Profile A))) (fun _ ↦ le_top)
    C.retained_no_top (hdet _ hQ hiso)

end TopologyByExample.OpenProblems.Solutions.CSigma
