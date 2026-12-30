/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# A hereditarily separable countable dense homogeneous space which is not coherent

Assume the continuum hypothesis. The space is a set of size `ℵ₁` with an almost disjoint family of
countably infinite blocks, each with two marked points. A proper subset is closed if it is covered
by finitely many blocks and a finite set, and contains both marked points of every block which it
meets in an infinite set. The dense sets are those not covered in this way, which gives hereditary
separability. Removing one marked point or the other from a block gives two compact sets whose
intersection is infinite and discrete.

The blocks are the translates of countably many disjoint sets under a free group on `ℵ₁`
generators. The points are added in levels, the level `β` consisting of free orbits of the free
group on the generators below `β`. The generator `γ` translates the levels above `γ`, and on the
countably many points of the levels up to `γ` it is built by finite approximations so that it
moves a given countable dense set onto the union of the basic blocks, while creating no new path
between two blocks and no new fixed point for the finitely many words considered so far. The
resulting action keeps the blocks almost disjoint and is by homeomorphisms, so the space is
countable dense homogeneous.

The hypothesis used is `Cardinal.continuum = Cardinal.aleph 1`, whose consistency with ZFC is
certified by `TopologyByExample.Forcing.chIndependentOfZFC`.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology Cardinal TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Resolved.TbeOp7957

/-! ### Paths through a partial permutation and a group action -/

section Extension

variable {H M : Type} [Group H]

private def Step (R : Set (M × M)) (e : Bool) (x y : M) : Prop :=
  if e then (x, y) ∈ R else (y, x) ∈ R

private def Path (ρ : H →* Equiv.Perm M) (R : Set (M × M)) : List (Bool × H) → M → M → Prop
  | [], x, y => x = y
  | s :: l, x, y => ∃ v, Step R s.1 x v ∧ Path ρ R l (ρ s.2 v) y

private def Red (s t : Bool × H) : Prop := s.2 = 1 → t.1 = s.1

private def Cyc (l : List (Bool × H)) : Prop :=
  l.IsChain Red ∧ ∀ s ∈ l.getLast?, ∀ t ∈ l.head?, Red s t

private def ends (R : Set (M × M)) : Set M := Prod.fst '' R ∪ Prod.snd '' R

private structure Fresh (ρ : H →* Equiv.Perm M) (R : Set (M × M)) (a b : M) (h : H) : Prop where
  out : ρ h b ∉ insert a (ends R)
  inn : ρ h⁻¹ b ∉ insert a (ends R)
  fix : h ≠ 1 → ρ h b ≠ b

variable {ρ : H →* Equiv.Perm M} {R : Set (M × M)} {a b : M}

private theorem eq_apply_inv {h : H} {v : M} (hv : ρ h v = b) : v = ρ h⁻¹ b := by
  rw [← hv, map_inv, Equiv.Perm.inv_def, Equiv.symm_apply_apply]

private theorem step_insert {e : Bool} {x v : M} (h : Step (insert (a, b) R) e x v) :
    Step R e x v ∨ (e = true ∧ x = a ∧ v = b) ∨ (e = false ∧ x = b ∧ v = a) := by
  cases e
  · rcases (show (v, x) ∈ insert (a, b) R from h) with h | h
    · simp only [Prod.mk.injEq] at h
      exact Or.inr (Or.inr ⟨rfl, h.2, h.1⟩)
    · exact Or.inl h
  · rcases (show (x, v) ∈ insert (a, b) R from h) with h | h
    · simp only [Prod.mk.injEq] at h
      exact Or.inr (Or.inl ⟨rfl, h.1, h.2⟩)
    · exact Or.inl h

private theorem mem_ends_of_step {e : Bool} {x v : M} (h : Step R e x v) :
    x ∈ ends R ∧ v ∈ ends R := by
  cases e
  · exact ⟨Or.inr ⟨(v, x), h, rfl⟩, Or.inl ⟨(v, x), h, rfl⟩⟩
  · exact ⟨Or.inl ⟨(x, v), h, rfl⟩, Or.inr ⟨(x, v), h, rfl⟩⟩

private theorem blocked {h : H} {e : Bool} {v : M} (hf : Fresh ρ R a b h)
    (he : h = 1 → e = true) : ¬ Step (insert (a, b) R) e (ρ h b) v := by
  intro hs
  rcases step_insert hs with hs | ⟨-, hx, -⟩ | ⟨rfl, hx, -⟩
  · exact hf.out (Or.inr (mem_ends_of_step hs).1)
  · exact hf.out (Or.inl hx)
  · exact hf.fix (fun h1 ↦ Bool.false_ne_true (he h1)) hx

private theorem endpoint_ne (hb : b ∉ insert a (ends R)) {l : List (Bool × H)} {x y : M}
    (hp : Path ρ (insert (a, b) R) l x y) (hl : l ≠ [])
    (hlast : ∀ s ∈ l.getLast?, s.2 = 1 → s.1 = false) (hf : ∀ s ∈ l, Fresh ρ R a b s.2) :
    y ≠ b := by
  induction l generalizing x with
  | nil => exact absurd rfl hl
  | cons s l ih =>
    obtain ⟨v, hs, hp⟩ := hp
    cases l with
    | nil =>
      intro hy
      have hv : ρ s.2 v = b := (show ρ s.2 v = y from hp).trans hy
      have hfs := hf s (by simp)
      rcases step_insert hs with hs | ⟨he, -, rfl⟩ | ⟨-, -, rfl⟩
      · exact hfs.inn (Or.inr (eq_apply_inv hv ▸ (mem_ends_of_step hs).2))
      · have h1 : s.2 = 1 := by_contra fun h ↦ hfs.fix h hv
        exact Bool.false_ne_true ((hlast s (by simp) h1).symm.trans he)
      · exact hfs.inn (Or.inl (eq_apply_inv hv).symm)
    | cons t l =>
      exact ih hp (by simp) (by simpa using hlast) fun u hu ↦ hf u (List.mem_cons_of_mem _ hu)

private theorem path_of_insert (hb : b ∉ insert a (ends R)) {l : List (Bool × H)} {x y : M}
    (hp : Path ρ (insert (a, b) R) l x y) (hl : l.IsChain Red)
    (hf : ∀ s ∈ l, Fresh ρ R a b s.2) (hhead : ∀ s ∈ l.head?, s.1 = false → x ≠ b)
    (hlast : ∀ s ∈ l.getLast?, s.1 = true → y = ρ s.2 b → False) : Path ρ R l x y := by
  induction l generalizing x with
  | nil => exact hp
  | cons s l ih =>
    obtain ⟨v, hs, hp⟩ := hp
    have hfs := hf s (by simp)
    rcases step_insert hs with hs | ⟨he, -, rfl⟩ | ⟨he, hx, -⟩
    · refine ⟨v, hs, ih hp hl.of_cons (fun u hu ↦ hf u (List.mem_cons_of_mem _ hu)) ?_ ?_⟩
      · intro t _ _ h
        exact hfs.inn (Or.inr (eq_apply_inv h ▸ (mem_ends_of_step hs).2))
      · intro t ht
        cases l with
        | nil => simp at ht
        | cons u l => exact hlast t (by simpa using ht)
    · cases l with
      | nil => exact (hlast s (by simp) he (show ρ s.2 v = y from hp).symm).elim
      | cons t l =>
        obtain ⟨w, ht, -⟩ := hp
        have hr : Red s t := (List.isChain_cons_cons.mp hl).1
        exact (blocked hfs (fun h1 ↦ (hr h1).trans he) ht).elim
    · exact (hhead s (by simp) he hx).elim

private theorem cycle_of_insert (hb : b ∉ insert a (ends R)) {l : List (Bool × H)} {x : M}
    (hp : Path ρ (insert (a, b) R) l x x) (hl : Cyc l) (hne : l ≠ [])
    (hf : ∀ s ∈ l, Fresh ρ R a b s.2) : Path ρ R l x x := by
  obtain ⟨s, m, rfl⟩ := List.exists_cons_of_ne_nil hne
  refine path_of_insert hb hp hl.1 hf ?_ ?_
  · intro t ht he hx
    obtain rfl : s = t := by simpa using ht
    refine endpoint_ne hb hp hne (fun u hu h1 ↦ ?_) hf hx
    exact (hl.2 u hu s (by simp) h1).symm.trans he
  · intro t ht he hx
    obtain ⟨w, hs, -⟩ := hp
    rw [hx] at hs
    refine blocked (hf t (List.mem_of_mem_getLast? ht)) (fun h1 ↦ ?_) hs
    exact (hl.2 t ht s (by simp) h1).trans he

private def flip (l : List (Bool × H)) : List (Bool × H) := l.map fun s ↦ (!s.1, s.2)

private theorem step_swap (e : Bool) (x y : M) : Step (Prod.swap '' R) (!e) x y ↔ Step R e x y := by
  cases e <;> simp [Step, image_swap_eq_preimage_swap]

private theorem path_swap (l : List (Bool × H)) (x y : M) :
    Path ρ (Prod.swap '' R) (flip l) x y ↔ Path ρ R l x y := by
  induction l generalizing x with
  | nil => rfl
  | cons s l ih =>
    change (∃ v, Step (Prod.swap '' R) (!s.1) x v ∧ Path ρ (Prod.swap '' R) (flip l) (ρ s.2 v) y) ↔
      ∃ v, Step R s.1 x v ∧ Path ρ R l (ρ s.2 v) y
    simp only [step_swap, ih]

private theorem red_flip : (fun s t : Bool × H ↦ Red (!s.1, s.2) (!t.1, t.2)) = Red := by
  ext s t
  simp [Red]

private theorem isChain_flip (l : List (Bool × H)) : (flip l).IsChain Red ↔ l.IsChain Red := by
  rw [flip, List.isChain_map, red_flip]

private theorem cyc_flip (l : List (Bool × H)) : Cyc (flip l) ↔ Cyc l := by
  unfold Cyc
  rw [isChain_flip]
  suffices l.IsChain Red →
      (((∀ h, l.getLast? = some (true, h) → ∀ k, l.head? = some (false, k) → ¬h = 1) ∧
          ∀ h, l.getLast? = some (false, h) → ∀ k, l.head? = some (true, k) → ¬h = 1) ↔
        (∀ h, l.getLast? = some (false, h) → ∀ k, l.head? = some (true, k) → ¬h = 1) ∧
          ∀ h, l.getLast? = some (true, h) → ∀ k, l.head? = some (false, k) → ¬h = 1) by
    simpa [flip, Red, List.getLast?_map, List.head?_map] using this
  exact fun _ ↦ and_comm

/-! ### The requirements -/

variable (ρ) (B : ℕ → Set M)

private def blk (i : H × ℕ) : Set M := ρ i.1 '' B i.2

private def Big (T : Set M) : Prop := ∀ F : Finset (H × ℕ), (T \ ⋃ i ∈ F, blk ρ B i).Infinite

private abbrev Req (H : Type) : Type :=
  (List (Bool × H) × (H × ℕ) × (H × ℕ)) ⊕ List (Bool × H)

private def Bad (R : Set (M × M)) : Req H → Set (M × M)
  | .inl (l, i, j) => {p | l ≠ [] ∧ l.IsChain Red ∧ p.1 ∈ blk ρ B i ∧ p.2 ∈ blk ρ B j ∧
      Path ρ R l p.1 p.2}
  | .inr l => {p | l ≠ [] ∧ Cyc l ∧ p.1 = p.2 ∧ Path ρ R l p.1 p.2}

private def flipReq : Req H → Req H
  | .inl (l, i, j) => .inl (flip l, i, j)
  | .inr l => .inr (flip l)

private theorem bad_swap (R : Set (M × M)) (r : Req H) :
    Bad ρ B (Prod.swap '' R) (flipReq r) = Bad ρ B R r := by
  rcases r with ⟨l, i, j⟩ | l
  · ext p
    change (flip l ≠ [] ∧ (flip l).IsChain Red ∧ p.1 ∈ blk ρ B i ∧ p.2 ∈ blk ρ B j ∧
      Path ρ (Prod.swap '' R) (flip l) p.1 p.2) ↔ _
    rw [isChain_flip, path_swap]
    simp [flip, Bad]
  · ext p
    change (flip l ≠ [] ∧ Cyc (flip l) ∧ p.1 = p.2 ∧
      Path ρ (Prod.swap '' R) (flip l) p.1 p.2) ↔ _
    rw [cyc_flip, path_swap]
    simp [flip, Bad]

private def letters : Req H → List (Bool × H)
  | .inl (l, _, _) => l
  | .inr l => l

private theorem mem_blk_mul {h g : H} {n : ℕ} {x : M} (hx : ρ h x ∈ blk ρ B (g, n)) :
    x ∈ blk ρ B (h⁻¹ * g, n) := by
  obtain ⟨y, hy, he⟩ := hx
  refine ⟨y, hy, ?_⟩
  change ρ (h⁻¹ * g) y = x
  rw [map_mul, Equiv.Perm.mul_apply, he]
  exact (eq_apply_inv rfl).symm.trans rfl

variable (hfix : ∀ g : H, g ≠ 1 → {x | ρ g x = x}.Finite)
include hfix

private theorem exists_edge {R : Set (M × M)} (hR : R.Finite) {Q : Set (Req H)} (hQ : Q.Finite)
    (a : M) {T : Set M} (hT : Big ρ B T) :
    ∃ b ∈ T, b ∉ insert a (ends R) ∧ ∀ r ∈ Q, Bad ρ B (insert (a, b) R) r ⊆ Bad ρ B R r := by
  classical
  set E := insert a (ends R) with hEdef
  have hE : E.Finite := ((hR.image _).union (hR.image _)).insert _
  set S : Set H := Prod.snd '' ⋃ r ∈ Q, {s | s ∈ letters r} with hSdef
  have hS : S.Finite := (hQ.biUnion fun r _ ↦ (letters r).finite_toSet).image _
  set G : Set M := E ∪ ⋃ h ∈ S, (ρ h ⁻¹' E ∪ ρ h⁻¹ ⁻¹' E ∪ {x | h ≠ 1 ∧ ρ h x = x}) with hGdef
  have hG : G.Finite := by
    refine hE.union (hS.biUnion fun h _ ↦ ?_)
    refine ((hE.preimage (ρ h).injective.injOn).union
      (hE.preimage (ρ h⁻¹).injective.injOn)).union ?_
    by_cases h1 : h = 1
    · exact finite_empty.subset fun x hx ↦ (hx.1 h1).elim
    · exact (hfix h h1).subset fun x hx ↦ hx.2
  let idx : Req H → Set (H × ℕ) := fun r ↦ match r with
    | .inl (_, i, j) => insert i ((fun h ↦ (h⁻¹ * j.1, j.2)) '' S)
    | .inr _ => ∅
  have hF : (⋃ r ∈ Q, idx r).Finite := by
    refine hQ.biUnion fun r _ ↦ ?_
    rcases r with ⟨l, i, j⟩ | l
    · exact (hS.image _).insert _
    · exact finite_empty
  obtain ⟨b, ⟨hbT, hbF⟩, hbG⟩ := ((hT hF.toFinset).sdiff hG).nonempty
  have hbE : b ∉ E := fun h ↦ hbG (Or.inl h)
  have hF' : ∀ r ∈ Q, ∀ i ∈ idx r, b ∉ blk ρ B i := fun r hr i hi h ↦
    hbF (mem_biUnion (x := i) (hF.mem_toFinset.mpr (mem_biUnion hr hi)) h)
  have hfresh : ∀ r ∈ Q, ∀ s ∈ letters r, Fresh ρ R a b s.2 := by
    intro r hr s hs
    have hsS : s.2 ∈ S := ⟨s, mem_biUnion hr hs, rfl⟩
    refine ⟨fun h ↦ hbG ?_, fun h ↦ hbG ?_, fun h1 h ↦ hbG ?_⟩
    · exact Or.inr (mem_biUnion hsS (Or.inl (Or.inl h)))
    · exact Or.inr (mem_biUnion hsS (Or.inl (Or.inr h)))
    · exact Or.inr (mem_biUnion hsS (Or.inr ⟨h1, h⟩))
  refine ⟨b, hbT, hbE, fun r hr p hp ↦ ?_⟩
  have hfr := hfresh r hr
  rcases r with ⟨l, i, j⟩ | l
  · obtain ⟨hne, hred, hi, hj, hpath⟩ := hp
    refine ⟨hne, hred, hi, hj, path_of_insert hbE hpath hred hfr ?_ ?_⟩
    · intro s _ _ h
      exact hF' _ hr i (mem_insert _ _) (h ▸ hi)
    · intro s hs _ h
      have hsS : s.2 ∈ S := ⟨s, mem_biUnion hr (List.mem_of_mem_getLast? hs), rfl⟩
      rw [h] at hj
      exact hF' _ hr _ (mem_insert_of_mem _ ⟨s.2, hsS, rfl⟩) (mem_blk_mul ρ B hj)
  · obtain ⟨hne, hcyc, he, hpath⟩ := hp
    refine ⟨hne, hcyc, he, ?_⟩
    rw [← he] at hpath ⊢
    exact cycle_of_insert hbE hpath hcyc hne hfr

omit hfix

private def PB (R : Set (M × M)) : Prop := ∀ p ∈ R, ∀ q ∈ R, p.1 = q.1 ↔ p.2 = q.2

private structure Good (A D : Set M) (R : Set (M × M)) : Prop where
  finite : R.Finite
  pb : PB R
  resp : ∀ p ∈ R, p.1 ∈ A ↔ p.2 ∈ D

private theorem Good.swap {A D : Set M} {R : Set (M × M)} (h : Good A D R) :
    Good D A (Prod.swap '' R) where
  finite := h.finite.image _
  pb := by
    rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩
    exact (h.pb p hp q hq).symm
  resp := by
    rintro _ ⟨p, hp, rfl⟩
    exact (h.resp p hp).symm

include hfix

private theorem extend_fst {A D : Set M} (hD : Big ρ B D) (hD' : Big ρ B Dᶜ)
    {R : Set (M × M)} (hR : Good A D R) {Q : Set (Req H)} (hQ : Q.Finite) (a : M) :
    ∃ R', R ⊆ R' ∧ Good A D R' ∧ (∃ y, (a, y) ∈ R') ∧ ∀ r ∈ Q, Bad ρ B R' r ⊆ Bad ρ B R r := by
  by_cases ha : ∃ y, (a, y) ∈ R
  · exact ⟨R, subset_rfl, hR, ha, fun _ _ ↦ subset_rfl⟩
  have hT : ∃ T, Big ρ B T ∧ ∀ b ∈ T, a ∈ A ↔ b ∈ D := by
    by_cases haA : a ∈ A
    · exact ⟨D, hD, fun b hb ↦ iff_of_true haA hb⟩
    · exact ⟨Dᶜ, hD', fun b hb ↦ iff_of_false haA hb⟩
  obtain ⟨T, hT, hTD⟩ := hT
  obtain ⟨b, hbT, hb, hbad⟩ := exists_edge ρ B hfix hR.finite hQ a hT
  refine ⟨insert (a, b) R, subset_insert _ _, ⟨hR.finite.insert _, ?_, ?_⟩,
    ⟨b, mem_insert _ _⟩, hbad⟩
  · have hna : ∀ q ∈ R, q.1 ≠ a := fun q hq h ↦ ha ⟨q.2, h ▸ hq⟩
    have hnb : ∀ q ∈ R, q.2 ≠ b := fun q hq h ↦ hb (Or.inr (Or.inr ⟨q, hq, h⟩))
    rintro p (rfl | hp) q (rfl | hq)
    · simp
    · exact iff_of_false (hna q hq).symm (hnb q hq).symm
    · exact iff_of_false (hna p hp) (hnb p hp)
    · exact hR.pb p hp q hq
  · rintro p (rfl | hp)
    · exact hTD b hbT
    · exact hR.resp p hp

private theorem extend_snd {A D : Set M} (hA : Big ρ B A) (hA' : Big ρ B Aᶜ)
    {R : Set (M × M)} (hR : Good A D R) {Q : Set (Req H)} (hQ : Q.Finite) (b : M) :
    ∃ R', R ⊆ R' ∧ Good A D R' ∧ (∃ x, (x, b) ∈ R') ∧ ∀ r ∈ Q, Bad ρ B R' r ⊆ Bad ρ B R r := by
  obtain ⟨R', hsub, hgood, ⟨y, hy⟩, hbad⟩ :=
    extend_fst ρ B hfix hA hA' hR.swap (hQ.image flipReq) b
  refine ⟨Prod.swap '' R', ?_, hgood.swap, ⟨y, (b, y), hy, rfl⟩, fun r hr ↦ ?_⟩
  · intro p hp
    exact ⟨p.swap, hsub ⟨p, hp, rfl⟩, p.swap_swap⟩
  · have h1 := hbad (flipReq r) (mem_image_of_mem _ hr)
    have h2 := bad_swap ρ B (Prod.swap '' R') r
    rw [image_image] at h2
    simp only [Prod.swap_swap, image_id'] at h2
    rw [bad_swap ρ B R r, h2] at h1
    exact h1

omit hfix

private def ev (σ : Equiv.Perm M) : List (Bool × H) → M → M
  | [], x => x
  | s :: l, x => ev σ l (ρ s.2 (if s.1 then σ x else σ.symm x))

include hfix

private theorem exists_perm [Countable H] [Countable M] [Nonempty M] {A D : Set M}
    (hD : Big ρ B D) (hD' : Big ρ B Dᶜ) (hA : Big ρ B A) (hA' : Big ρ B Aᶜ) :
    ∃ σ : Equiv.Perm M, σ '' A = D ∧
      (∀ l i j, l ≠ [] → l.IsChain Red → {x | x ∈ blk ρ B i ∧ ev ρ σ l x ∈ blk ρ B j}.Finite) ∧
      (∀ l : List (Bool × H), l ≠ [] → Cyc l → {x | ev ρ σ l x = x}.Finite) := by
  have : Nonempty (Req H) := ⟨.inr []⟩
  obtain ⟨req, hreq⟩ := exists_surjective_nat (Req H)
  obtain ⟨task, htask⟩ := exists_surjective_nat (M × Bool)
  have key : ∀ (k : ℕ) (R : {R : Set (M × M) // Good A D R}), ∃ R' : {R // Good A D R},
      R.val ⊆ R'.val ∧ (((task k).2 = true → ∃ y, ((task k).1, y) ∈ R'.val) ∧
      ((task k).2 = false → ∃ x, (x, (task k).1) ∈ R'.val)) ∧
      ∀ r ∈ req '' Iic k,
        Bad ρ B R'.val r ⊆ Bad ρ B R.val r := by
    intro k R
    have hQ : (req '' Iic k).Finite := (finite_Iic k).image _
    cases h : (task k).2
    · obtain ⟨R', h1, h2, h3, h4⟩ := extend_snd ρ B hfix hA hA' R.property hQ (task k).1
      exact ⟨⟨R', h2⟩, h1, ⟨fun h ↦ (Bool.false_ne_true h).elim, fun _ ↦ h3⟩, h4⟩
    · obtain ⟨R', h1, h2, h3, h4⟩ := extend_fst ρ B hfix hD hD' R.property hQ (task k).1
      exact ⟨⟨R', h2⟩, h1, ⟨fun _ ↦ h3, fun h ↦ (Bool.false_ne_true h.symm).elim⟩, h4⟩
  choose nxt hsub htot hbad using key
  have hempty : Good A D (∅ : Set (M × M)) :=
    ⟨finite_empty, fun p hp ↦ (notMem_empty p hp).elim, fun p hp ↦ (notMem_empty p hp).elim⟩
  let seq : ℕ → {R : Set (M × M) // Good A D R} := fun n ↦ Nat.rec ⟨∅, hempty⟩ nxt n
  have hmono : Monotone fun n ↦ (seq n).val := monotone_nat_of_le_succ fun n ↦ hsub n (seq n)
  have huniq : ∀ {p q : M × M} {m n : ℕ}, p ∈ (seq m).val → q ∈ (seq n).val →
      (p.1 = q.1 ↔ p.2 = q.2) := fun {p q m n} hp hq ↦
    (seq (max m n)).property.pb p (hmono (le_max_left m n) hp) q (hmono (le_max_right m n) hq)
  have hdom : ∀ x, ∃ y, ∃ n, (x, y) ∈ (seq n).val := by
    intro x
    obtain ⟨k, hk⟩ := htask (x, true)
    obtain ⟨y, hy⟩ := (htot k (seq k)).1 (by rw [hk])
    rw [hk] at hy
    exact ⟨y, k + 1, hy⟩
  have hran : ∀ y, ∃ x, ∃ n, (x, y) ∈ (seq n).val := by
    intro y
    obtain ⟨k, hk⟩ := htask (y, false)
    obtain ⟨x, hx⟩ := (htot k (seq k)).2 (by rw [hk])
    rw [hk] at hx
    exact ⟨x, k + 1, hx⟩
  choose f n hf using hdom
  have hbij : Bijective f := by
    refine ⟨fun x x' h ↦ (huniq (hf x) (hf x')).2 h, fun y ↦ ?_⟩
    obtain ⟨x, m, hx⟩ := hran y
    exact ⟨x, (huniq (hf x) hx).1 rfl⟩
  let σ := Equiv.ofBijective f hbij
  have hstep : ∀ (e : Bool) x, ∃ k, Step (seq k).val e x (if e then σ x else σ.symm x) := by
    intro e x
    cases e
    · refine ⟨n (σ.symm x), ?_⟩
      have h : f (σ.symm x) = x := σ.apply_symm_apply x
      have := hf (σ.symm x)
      rw [h] at this
      exact this
    · exact ⟨n x, hf x⟩
  have hstepmono : ∀ {e x y} {k k' : ℕ}, k ≤ k' → Step (seq k).val e x y →
      Step (seq k').val e x y := by
    intro e x y k k' h hs
    cases e
    · exact hmono h (show (y, x) ∈ (seq k).val from hs)
    · exact hmono h (show (x, y) ∈ (seq k).val from hs)
  have hpathmono : ∀ {l x y} {k k' : ℕ}, k ≤ k' → Path ρ (seq k).val l x y →
      Path ρ (seq k').val l x y := by
    intro l x y k k' h
    induction l generalizing x with
    | nil => exact id
    | cons s l ih =>
      rintro ⟨v, hs, hp⟩
      exact ⟨v, hstepmono h hs, ih hp⟩
  have hpath : ∀ l x, ∃ k, Path ρ (seq k).val l x (ev ρ σ l x) := by
    intro l
    induction l with
    | nil => exact fun x ↦ ⟨0, rfl⟩
    | cons s l ih =>
      intro x
      obtain ⟨k, hk⟩ := hstep s.1 x
      obtain ⟨k', hk'⟩ := ih (ρ s.2 (if s.1 then σ x else σ.symm x))
      exact ⟨max k k', _, hstepmono (le_max_left _ _) hk, hpathmono (le_max_right _ _) hk'⟩
  have hdown : ∀ (j m : ℕ), j ≤ m → Bad ρ B (seq m).val (req j) ⊆ Bad ρ B (seq j).val (req j) := by
    intro j m h
    induction m, h using Nat.le_induction with
    | base => exact subset_rfl
    | succ m h ih => exact (hbad m (seq m) (req j) ⟨j, h, rfl⟩).trans ih
  have hstart : ∀ (j : ℕ) (l : List (Bool × H)) x y, l ≠ [] → Path ρ (seq j).val l x y →
      x ∈ ends (seq j).val := by
    rintro j (_ | ⟨s, l⟩) x y hl hp
    · exact (hl rfl).elim
    · obtain ⟨v, hs, -⟩ := hp
      exact (mem_ends_of_step hs).1
  have hends : ∀ j, (ends (seq j).val).Finite := fun j ↦
    ((seq j).property.finite.image _).union ((seq j).property.finite.image _)
  refine ⟨σ, ?_, ?_, ?_⟩
  · have h : ∀ x, x ∈ A ↔ σ x ∈ D := fun x ↦ (seq (n x)).property.resp _ (hf x)
    ext y
    obtain ⟨x, rfl⟩ := σ.surjective y
    rw [σ.injective.mem_set_image, h]
  · intro l i j hl hred
    obtain ⟨t, ht⟩ := hreq (.inl (l, i, j))
    refine (hends t).subset fun x hx ↦ ?_
    obtain ⟨k, hk⟩ := hpath l x
    have h1 : (x, ev ρ σ l x) ∈ Bad ρ B (seq (max k t)).val (req t) := by
      rw [ht]
      exact ⟨hl, hred, hx.1, hx.2, hpathmono (le_max_left _ _) hk⟩
    have h2 := hdown t _ (le_max_right k t) h1
    rw [ht] at h2
    exact hstart t l _ _ hl h2.2.2.2.2
  · intro l hl hcyc
    obtain ⟨t, ht⟩ := hreq (.inr l)
    refine (hends t).subset fun x hx ↦ ?_
    obtain ⟨k, hk⟩ := hpath l x
    rw [show ev ρ σ l x = x from hx] at hk
    have h1 : (x, x) ∈ Bad ρ B (seq (max k t)).val (req t) := by
      rw [ht]
      exact ⟨hl, hcyc, rfl, hpathmono (le_max_left _ _) hk⟩
    have h2 := hdown t _ (le_max_right k t) h1
    rw [ht] at h2
    exact hstart t l _ _ hl h2.2.2.2

end Extension

/-! ### The underlying set and the generators -/

private abbrev Ω : Type := (Cardinal.aleph 1 : Cardinal.{0}).ord.ToType

private theorem aleph0_le_aleph_one' : ℵ₀ ≤ (Cardinal.aleph 1 : Cardinal.{0}) :=
  Cardinal.aleph0_le_aleph 1

private instance : NoMaxOrder Ω := Cardinal.noMaxOrder aleph0_le_aleph_one'

private instance : Nonempty Ω := by
  rw [← Cardinal.mk_ne_zero_iff, Cardinal.mk_ord_toType]
  exact (Cardinal.aleph_pos 1).ne'

private noncomputable instance : OrderBot Ω := WellFoundedLT.toOrderBot Ω

private instance (a : Ω) : Countable (Iio a) := by
  have h : #(Iio a) < Cardinal.aleph 1 :=
    (Cardinal.mk_Iio_lt a (by rw [Cardinal.mk_ord_toType, Ordinal.type_toType])).trans_eq
      (Cardinal.mk_ord_toType _)
  exact Cardinal.mk_le_aleph0_iff.mp
    (Order.lt_succ_iff.mp (h.trans_eq Cardinal.succ_aleph0.symm))

private instance {α : Type} [Countable α] : Countable (FreeGroup α) :=
  (show Surjective (Quot.mk FreeGroup.Red.Step : List (α × Bool) → FreeGroup α) from
    Quot.mk_surjective).countable

/-- The points: at level `β`, countably many free orbits of the free group on the generators
below `β`. -/
private abbrev X : Type := Σ β : Ω, FreeGroup (Iio β) × ℕ

private abbrev Lvl (γ : Ω) : Type := {p : X // p.1 ≤ γ}

private instance (γ : Ω) : Countable (Lvl γ) := by
  have : Countable (Iic γ) := by
    rw [← insert_Iio]
    exact ((Set.to_countable (Iio γ)).insert γ).to_subtype
  refine Injective.countable
    (f := fun p : Lvl γ ↦ (⟨⟨p.val.1, p.property⟩, p.val.2⟩ :
      Σ β : Iic γ, FreeGroup (Iio β.val) × ℕ)) ?_
  rintro ⟨⟨a, u⟩, ha⟩ ⟨⟨b, v⟩, hb⟩ h
  obtain ⟨h1, h2⟩ := Sigma.mk.inj_iff.mp h
  obtain rfl : a = b := congrArg Subtype.val h1
  obtain rfl := eq_of_heq h2
  rfl

private noncomputable def shift (γ : Ω) : Equiv.Perm X :=
  Equiv.sigmaCongrRight fun β ↦
    if h : γ < β then (Equiv.mulLeft (FreeGroup.of ⟨γ, h⟩)).prodCongr (Equiv.refl ℕ)
    else Equiv.refl _

private theorem shift_fst (γ : Ω) (p : X) : (shift γ p).1 = p.1 := rfl

private theorem shift_of_lt {γ : Ω} {p : X} (h : γ < p.1) :
    shift γ p = ⟨p.1, FreeGroup.of ⟨γ, h⟩ * p.2.1, p.2.2⟩ := by
  obtain ⟨β, u, n⟩ := p
  have h' : γ < β := h
  simp [shift, h']

private noncomputable def gen (γ : Ω) (s : Equiv.Perm (Lvl γ)) : Equiv.Perm X :=
  Equiv.Perm.subtypeCongr s ((shift γ).subtypePerm fun _ ↦ Iff.rfl)

private theorem gen_le {γ : Ω} (s : Equiv.Perm (Lvl γ)) {p : X} (h : p.1 ≤ γ) :
    gen γ s p = (s ⟨p, h⟩).val :=
  Equiv.Perm.subtypeCongr.left_apply (p := fun q : X ↦ q.1 ≤ γ) _ _ h

private theorem gen_gt {γ : Ω} (s : Equiv.Perm (Lvl γ)) {p : X} (h : γ < p.1) :
    gen γ s p = shift γ p :=
  Equiv.Perm.subtypeCongr.right_apply (p := fun q : X ↦ q.1 ≤ γ) _ _ h.not_ge

private theorem gen_le_iff {δ γ : Ω} (h : δ ≤ γ) (s : Equiv.Perm (Lvl δ)) (p : X) :
    (gen δ s p).1 ≤ γ ↔ p.1 ≤ γ := by
  rcases le_or_gt p.1 δ with hp | hp
  · rw [gen_le s hp]
    exact iff_of_true ((s ⟨p, hp⟩).property.trans h) (hp.trans h)
  · rw [gen_gt s hp, shift_fst]

private theorem gen_lt {δ γ : Ω} (h : δ < γ) (s : Equiv.Perm (Lvl δ)) {p : X} (hp : p.1 < γ) :
    (gen δ s p).1 < γ := by
  rcases le_or_gt p.1 δ with hp' | hp'
  · rw [gen_le s hp']
    exact (s ⟨p, hp'⟩).property.trans_lt h
  · rwa [gen_gt s hp', shift_fst]

private theorem lift_pred {ι : Type} {g : ι → Equiv.Perm X} {P : X → Prop}
    (hg : ∀ i p, P (g i p) ↔ P p) (w : FreeGroup ι) (p : X) :
    P (FreeGroup.lift g w p) ↔ P p := by
  induction w using FreeGroup.induction_on generalizing p with
  | one => simp
  | of i => simpa using hg i p
  | inv_of i _ =>
    have h := hg i ((g i)⁻¹ p)
    rw [Equiv.Perm.inv_def, Equiv.apply_symm_apply] at h
    simpa [Equiv.Perm.inv_def] using h.symm
  | mul u v hu hv =>
    rw [map_mul, Equiv.Perm.mul_apply, hu, hv]

/-- The action on the levels up to `γ` of the free group on the earlier generators. -/
private noncomputable def act (γ : Ω) (s : ∀ δ : Iio γ, Equiv.Perm (Lvl δ.val)) :
    FreeGroup (Iio γ) →* Equiv.Perm (Lvl γ) :=
  FreeGroup.lift fun δ ↦
    (gen δ.val (s δ)).subtypePerm fun p ↦ gen_le_iff (le_of_lt δ.property) (s δ) p

private theorem act_val (γ : Ω) (s : ∀ δ : Iio γ, Equiv.Perm (Lvl δ.val))
    (w : FreeGroup (Iio γ)) (x : Lvl γ) :
    (act γ s w x).val = FreeGroup.lift (fun δ : Iio γ ↦ gen δ.val (s δ)) w x.val := by
  induction w using FreeGroup.induction_on generalizing x with
  | one => simp
  | of i => simp [act]
  | inv_of i _ =>
    simp only [act, map_inv, FreeGroup.lift_apply_of]
    rfl
  | mul u v hu hv =>
    rw [map_mul, map_mul, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, hu, hv]

/-! ### The blocks and the recursion -/

private noncomputable def pt (β : Ω) (k : ℕ) : X := ⟨β, 1, k⟩

private theorem pt_injective (β : Ω) : Injective (pt β) := fun a b h ↦ by
  have := eq_of_heq (Sigma.mk.inj_iff.mp h).2
  exact congrArg Prod.snd this

private noncomputable def blockPt (n k : ℕ) : X := pt ⊥ (Nat.pair (n + 1) k)

private noncomputable def Bk (n : ℕ) : Set X := range (blockPt n)

private noncomputable def Dee : Set X := ⋃ n, Bk n

private theorem blockPt_injective {n n' k k' : ℕ} (h : blockPt n k = blockPt n' k') :
    n = n' ∧ k = k' := by
  have := Nat.pair_eq_pair.mp (pt_injective _ h)
  exact ⟨Nat.succ_injective this.1, this.2⟩

private theorem Bk_disjoint {n m : ℕ} (h : n ≠ m) : {x ∈ Bk n | x ∈ Bk m} = ∅ := by
  refine eq_empty_of_forall_notMem fun x ⟨⟨k, hk⟩, k', hk'⟩ ↦ h ?_
  exact (blockPt_injective (hk.trans hk'.symm)).1

private theorem Bk_infinite (n : ℕ) : (Bk n).Infinite :=
  infinite_range_of_injective fun _ _ h ↦ (blockPt_injective h).2

private theorem Bk_fst {n : ℕ} {x : X} (h : x ∈ Bk n) : x.1 = ⊥ := by
  obtain ⟨k, rfl⟩ := h
  rfl

private theorem pt_zero_notMem (β : Ω) (k n : ℕ) : pt β (Nat.pair 0 k) ∉ Bk n := by
  rintro ⟨k', h⟩
  have h1 : (blockPt n k').1 = β := congrArg Sigma.fst h
  obtain rfl : ⊥ = β := h1
  have := Nat.pair_eq_pair.mp (pt_injective _ h)
  exact Nat.succ_ne_zero _ this.1

/-- The countable subsets to be treated, each listed cofinally often. -/
private abbrev Task : Type := {t : Set X // t.Countable} × Ω

private def Blocks (γ : Ω) (n : ℕ) : Set (Lvl γ) := {x | x.val ∈ Bk n}

private def DeeL (γ : Ω) : Set (Lvl γ) := ⋃ n, Blocks γ n

open scoped Classical in
private noncomputable def target (e : Ω → Task) (γ : Ω)
    (ρ : FreeGroup (Iio γ) →* Equiv.Perm (Lvl γ)) : Set (Lvl γ) :=
  if Big ρ (Blocks γ) {x | x.val ∈ (e γ).1.val} ∧ ∀ p ∈ (e γ).1.val, p.1 < γ then
    {x | x.val ∈ (e γ).1.val}
  else DeeL γ

private structure Step' (e : Ω → Task) (γ : Ω) (s : ∀ δ : Iio γ, Equiv.Perm (Lvl δ.val))
    (t : Equiv.Perm (Lvl γ)) : Prop where
  image : t '' target e γ (act γ s) = DeeL γ
  paths : ∀ (l : List (Bool × FreeGroup (Iio γ))) i j, l ≠ [] → l.IsChain Red →
    {x | x ∈ blk (act γ s) (Blocks γ) i ∧
      ev (act γ s) t l x ∈ blk (act γ s) (Blocks γ) j}.Finite
  cycles : ∀ l : List (Bool × FreeGroup (Iio γ)), l ≠ [] → Cyc l →
    {x | ev (act γ s) t l x = x}.Finite

open scoped Classical in
private noncomputable def sig (e : Ω → Task) : ∀ γ : Ω, Equiv.Perm (Lvl γ) :=
  wellFounded_lt.fix fun γ ih ↦
    if h : ∃ t, Step' e γ (fun δ ↦ ih δ.val δ.property) t then h.choose else 1

private theorem sig_spec (e : Ω → Task) (γ : Ω)
    (h : ∃ t, Step' e γ (fun δ ↦ sig e δ.val) t) :
    Step' e γ (fun δ ↦ sig e δ.val) (sig e γ) := by
  classical
  have he : sig e γ = if h : ∃ t, Step' e γ (fun δ ↦ sig e δ.val) t then h.choose else 1 :=
    wellFounded_lt.fix_eq _ γ
  rw [he, dite_eq_left h]
  exact h.choose_spec

private noncomputable def f (e : Ω → Task) (γ : Ω) : Equiv.Perm X := gen γ (sig e γ)

private noncomputable def phi (e : Ω → Task) : FreeGroup Ω →* Equiv.Perm X :=
  FreeGroup.lift (f e)

private def incl (γ : Ω) : FreeGroup (Iio γ) →* FreeGroup Ω := FreeGroup.map Subtype.val

private theorem incl_injective (γ : Ω) : Injective (incl γ) :=
  FreeGroup.map_injective Subtype.val_injective

private theorem phi_incl (e : Ω → Task) (γ : Ω) (w : FreeGroup (Iio γ)) :
    phi e (incl γ w) = FreeGroup.lift (fun δ : Iio γ ↦ gen δ.val (sig e δ.val)) w := by
  have h : (phi e).comp (incl γ) =
      FreeGroup.lift (fun δ : Iio γ ↦ gen δ.val (sig e δ.val)) := by
    ext1 δ
    simp [phi, incl, f]
  exact DFunLike.congr_fun h w

private theorem act_phi (e : Ω → Task) (γ : Ω) (w : FreeGroup (Iio γ)) (x : Lvl γ) :
    (act γ (fun δ ↦ sig e δ.val) w x).val = phi e (incl γ w) x.val := by
  rw [act_val, phi_incl]

private structure Inv (e : Ω → Task) (γ : Ω) : Prop where
  almost : ∀ (h : FreeGroup (Iio γ)) (n m : ℕ), (h ≠ 1 ∨ n ≠ m) →
    {x ∈ Bk n | phi e (incl γ h) x ∈ Bk m}.Finite
  fixed : ∀ h : FreeGroup (Iio γ), h ≠ 1 → {x | phi e (incl γ h) x = x}.Finite

private theorem big_Dee {H M : Type} [Group H] {ρ : H →* Equiv.Perm M} {B : ℕ → Set M}
    (hinf : ∀ n, (B n).Infinite)
    (had : ∀ (g : H) (n m : ℕ), (g ≠ 1 ∨ n ≠ m) → {x ∈ B n | ρ g x ∈ B m}.Finite) :
    Big ρ B (⋃ n, B n) := by
  intro F
  obtain ⟨n, hn⟩ := ((F.finite_toSet.image fun i ↦ i.2).infinite_compl).nonempty
  have hfin : (B n ∩ ⋃ i ∈ F, blk ρ B i).Finite := by
    rw [inter_iUnion₂]
    refine F.finite_toSet.biUnion fun i hi ↦ ?_
    have hne : i.2 ≠ n := fun h ↦ hn ⟨i, hi, h⟩
    refine ((had i.1 i.2 n (Or.inr hne)).image (ρ i.1)).subset ?_
    rintro _ ⟨hx, y, hy, rfl⟩
    exact ⟨y, ⟨hy, hx⟩, rfl⟩
  refine Set.Infinite.mono ?_ ((hinf n).sdiff hfin)
  intro x hx
  exact ⟨mem_iUnion.mpr ⟨n, hx.1⟩, fun h ↦ hx.2 ⟨hx.1, h⟩⟩

private theorem step_exists (e : Ω → Task) (γ : Ω) (hI : Inv e γ) :
    ∃ t, Step' e γ (fun δ ↦ sig e δ.val) t := by
  set ρ := act γ (fun δ ↦ sig e δ.val) with hρ
  have hval : ∀ w x, (ρ w x).val = phi e (incl γ w) x.val := act_phi e γ
  have hfix : ∀ g : FreeGroup (Iio γ), g ≠ 1 → {x | ρ g x = x}.Finite := by
    intro g hg
    refine ((hI.fixed g hg).preimage Subtype.val_injective.injOn).subset fun x hx ↦ ?_
    change phi e (incl γ g) x.val = x.val
    rw [← hval]
    exact congrArg Subtype.val hx
  have had : ∀ (g : FreeGroup (Iio γ)) (n m : ℕ), (g ≠ 1 ∨ n ≠ m) →
      {x ∈ Blocks γ n | ρ g x ∈ Blocks γ m}.Finite := by
    intro g n m h
    refine ((hI.almost g n m h).preimage Subtype.val_injective.injOn).subset fun x hx ↦ ?_
    refine ⟨hx.1, ?_⟩
    rw [← hval]
    exact hx.2
  have hinf : ∀ n, (Blocks γ n).Infinite := by
    intro n
    have hsub : Bk n ⊆ range (Subtype.val : Lvl γ → X) := fun x hx ↦ by
      rw [Subtype.range_coe_subtype]
      exact (Bk_fst hx).le.trans bot_le
    exact (Bk_infinite n).preimage hsub
  let Z : Set (Lvl γ) := {x | x.val ∈ range fun k ↦ pt γ (Nat.pair 0 k)}
  have hZinf : Z.Infinite := by
    refine (infinite_range_of_injective fun a b h ↦ ?_).preimage fun x hx ↦ ?_
    · exact (Nat.pair_eq_pair.mp (pt_injective γ h)).2
    · obtain ⟨k, rfl⟩ := hx
      exact ⟨⟨_, le_rfl⟩, rfl⟩
  have hZblk : ∀ i, Disjoint Z (blk ρ (Blocks γ) i) := by
    rintro ⟨g, n⟩
    rw [disjoint_left]
    rintro x ⟨k, hk⟩ ⟨y, hy, rfl⟩
    rcases eq_bot_or_bot_lt γ with hγ | hγ
    · have : IsEmpty (Iio γ) := ⟨fun δ ↦ by
        have h : δ.val < γ := δ.property
        exact not_lt_bot (h.trans_le hγ.le)⟩
      have h1 : ρ g = 1 := (congrArg ρ (Subsingleton.elim g 1)).trans (map_one ρ)
      have h2 : (ρ g y).val = y.val := by rw [h1]; rfl
      exact pt_zero_notMem γ k n (Eq.mpr (congrArg (fun z ↦ z ∈ Bk n) (hk.trans h2)) hy)
    · have hlt : (ρ g y).val.1 < γ := by
        rw [hval, phi_incl]
        have hy' : y.val.1 < γ := (Bk_fst hy).le.trans_lt hγ
        have key : ∀ (w : FreeGroup (Iio γ)) (p : X),
            (FreeGroup.lift (fun δ : Iio γ ↦ gen δ.val (sig e δ.val)) w p).1 < γ ↔ p.1 < γ := by
          refine lift_pred (P := fun p : X ↦ p.1 < γ) fun δ p ↦ ?_
          refine ⟨fun h ↦ ?_, gen_lt δ.property _⟩
          rcases le_or_gt p.1 δ.val with hp | hp
          · exact hp.trans_lt δ.property
          · rwa [gen_gt _ hp, shift_fst] at h
        exact (key g y.val).mpr hy'
      rw [← hk] at hlt
      exact lt_irrefl γ hlt
  have hZbig : ∀ T : Set (Lvl γ), Z ⊆ T → Big ρ (Blocks γ) T := by
    intro T hT F
    refine hZinf.mono fun x hx ↦ ⟨hT hx, fun h ↦ ?_⟩
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp h
    exact disjoint_left.mp (hZblk i) hx hi
  have hDbig : Big ρ (Blocks γ) (DeeL γ) := big_Dee hinf had
  have hZD : Z ⊆ (DeeL γ)ᶜ := by
    intro x hx h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    refine disjoint_left.mp (hZblk (1, n)) hx ⟨x, hn, ?_⟩
    simp
  have hA : Big ρ (Blocks γ) (target e γ ρ) ∧ Z ⊆ (target e γ ρ)ᶜ := by
    unfold target
    split_ifs with h
    · refine ⟨h.1, ?_⟩
      rintro x ⟨k, hk⟩ hx
      have := h.2 _ hx
      rw [← hk] at this
      exact lt_irrefl γ this
    · exact ⟨hDbig, hZD⟩
  have : Nonempty (Lvl γ) := ⟨⟨pt γ 0, le_rfl⟩⟩
  obtain ⟨t, h1, h2, h3⟩ := exists_perm ρ (Blocks γ) hfix hDbig (hZbig _ hZD) hA.1
    (hZbig _ hA.2)
  exact ⟨t, h1, h2, h3⟩

/-! ### Normal forms in the new generator -/

private def letter (δ : Ω) (b : Bool) : FreeGroup Ω :=
  if b then FreeGroup.of δ else (FreeGroup.of δ)⁻¹

private def word (δ : Ω) : List (Bool × FreeGroup (Iio δ)) → FreeGroup Ω
  | [] => 1
  | s :: l => word δ l * incl δ s.2 * letter δ s.1

private theorem word_append (δ : Ω) (l l' : List (Bool × FreeGroup (Iio δ))) :
    word δ (l ++ l') = word δ l' * word δ l := by
  induction l with
  | nil => simp [word]
  | cons s l ih => simp [word, ih, mul_assoc]

private noncomputable abbrev upTo (δ : Ω) : Subgroup (FreeGroup Ω) :=
  Subgroup.closure (FreeGroup.of '' Iic δ)

private theorem of_mem_upTo {a δ : Ω} (h : a ≤ δ) : FreeGroup.of a ∈ upTo δ :=
  Subgroup.subset_closure (mem_image_of_mem _ h)

private theorem letter_mem_upTo (δ : Ω) (b : Bool) : letter δ b ∈ upTo δ := by
  cases b
  · exact inv_mem (of_mem_upTo le_rfl)
  · exact of_mem_upTo le_rfl

private theorem upTo_mono : Monotone upTo := fun _ _ h ↦
  Subgroup.closure_mono (image_mono (Iic_subset_Iic.mpr h))

private theorem incl_of (γ : Ω) (a : Iio γ) : incl γ (FreeGroup.of a) = FreeGroup.of a.val := by
  simp [incl]

private theorem incl_mem_upTo {γ : Ω} [Nonempty (Iio γ)] (h : FreeGroup (Iio γ)) :
    ∃ δ < γ, incl γ h ∈ upTo δ := by
  induction h using FreeGroup.induction_on with
  | one =>
    obtain ⟨a⟩ := ‹Nonempty (Iio γ)›
    exact ⟨a.val, a.property, by simp⟩
  | of a => exact ⟨a.val, a.property, incl_of γ a ▸ of_mem_upTo le_rfl⟩
  | inv_of a _ =>
    refine ⟨a.val, a.property, ?_⟩
    rw [map_inv, incl_of]
    exact inv_mem (of_mem_upTo le_rfl)
  | mul u v hu hv =>
    obtain ⟨d, hd, hu⟩ := hu
    obtain ⟨d', hd', hv⟩ := hv
    refine ⟨max d d', max_lt hd hd', ?_⟩
    rw [map_mul]
    exact mul_mem (upTo_mono (le_max_left _ _) hu) (upTo_mono (le_max_right _ _) hv)

private theorem incl_mul_word (δ : Ω) (h : FreeGroup (Iio δ))
    (l : List (Bool × FreeGroup (Iio δ))) (h0 : FreeGroup (Iio δ)) :
    ∃ l' h0', word δ l' * incl δ h0' = incl δ h * (word δ l * incl δ h0) ∧
      l'.length = l.length ∧ (l ≠ [] → h0' = h0) := by
  rcases l.eq_nil_or_concat' with rfl | ⟨m, s, rfl⟩
  · exact ⟨[], h * h0, by simp [word], rfl, fun h ↦ (h rfl).elim⟩
  · refine ⟨m ++ [(s.1, h * s.2)], h0, ?_, by simp, fun _ ↦ rfl⟩
    simp [word_append, word, mul_assoc]

private theorem exists_word {δ : Ω} {w : FreeGroup Ω} (hw : w ∈ upTo δ) :
    ∃ l h0, word δ l * incl δ h0 = w := by
  have low : ∀ a ≤ δ, a ≠ δ → ∃ b : Iio δ, b.val = a := fun a ha hne ↦
    ⟨⟨a, lt_of_le_of_ne ha hne⟩, rfl⟩
  have top : ∀ (b : Bool) l h0, letter δ b * (word δ l * incl δ h0) =
      word δ (l ++ [(b, 1)]) * incl δ h0 := by
    intro b l h0
    simp [word_append, word, mul_assoc]
  induction hw using Subgroup.closure_induction_left with
  | one => exact ⟨[], 1, by simp [word]⟩
  | mul_left x hx y _ ih =>
    obtain ⟨a, ha, rfl⟩ := hx
    obtain ⟨l, h0, rfl⟩ := ih
    by_cases had : a = δ
    · subst had
      exact ⟨_, h0, (top true l h0).symm⟩
    · obtain ⟨b, rfl⟩ := low a ha had
      obtain ⟨l', h0', h, -⟩ := incl_mul_word δ (FreeGroup.of b) l h0
      exact ⟨l', h0', by rw [h, incl_of]⟩
  | inv_mul_cancel x hx y _ ih =>
    obtain ⟨a, ha, rfl⟩ := hx
    obtain ⟨l, h0, rfl⟩ := ih
    by_cases had : a = δ
    · subst had
      exact ⟨_, h0, (top false l h0).symm⟩
    · obtain ⟨b, rfl⟩ := low a ha had
      obtain ⟨l', h0', h, -⟩ := incl_mul_word δ (FreeGroup.of b)⁻¹ l h0
      exact ⟨l', h0', by rw [h, map_inv, incl_of]⟩

private theorem exists_shorter {δ : Ω} (l : List (Bool × FreeGroup (Iio δ)))
    (h0 : FreeGroup (Iio δ)) (hl : ¬l.IsChain Red) :
    ∃ l' h0', word δ l' * incl δ h0' = word δ l * incl δ h0 ∧ l'.length < l.length := by
  rw [List.isChain_iff_getElem] at hl
  push Not at hl
  obtain ⟨i, hi, hr⟩ := hl
  have hsplit : l = l.take i ++ l[i] :: l[i + 1] :: l.drop (i + 2) := by
    rw [← List.drop_eq_getElem_cons, ← List.drop_eq_getElem_cons, List.take_append_drop]
  obtain ⟨h1, h2⟩ := Classical.not_imp.mp hr
  have hc : letter δ l[i + 1].1 * letter δ l[i].1 = 1 := by
    revert h2
    cases l[i + 1].1 <;> cases l[i].1 <;> simp [letter]
  obtain ⟨l', h0', he, hlen, -⟩ := incl_mul_word δ l[i + 1].2 (l.take i) h0
  refine ⟨l' ++ l.drop (i + 2), h0', ?_, ?_⟩
  · conv_rhs => rw [hsplit]
    rw [word_append, word_append, mul_assoc, he]
    simp only [word, h1, map_one, mul_one, mul_assoc]
    rw [← mul_assoc (letter δ _) (letter δ _), hc, one_mul]
  · simp only [List.length_append, List.length_drop, hlen, List.length_take]
    omega

/-! ### Words acting on the points -/

private theorem phi_of (e : Ω → Task) (a : Ω) : phi e (FreeGroup.of a) = f e a := by
  simp [phi]

private theorem phi_letter (e : Ω → Task) (δ : Ω) (b : Bool) (x : Lvl δ) :
    phi e (letter δ b) x.val = (if b then sig e δ x else (sig e δ).symm x).val := by
  cases b
  · change phi e (FreeGroup.of δ)⁻¹ x.val = ((sig e δ).symm x).val
    rw [map_inv, phi_of, Equiv.Perm.inv_def, Equiv.symm_apply_eq]
    change x.val = gen δ (sig e δ) ((sig e δ).symm x).val
    rw [gen_le _ ((sig e δ).symm x).property]
    simp
  · change phi e (FreeGroup.of δ) x.val = (sig e δ x).val
    rw [phi_of]
    exact gen_le _ x.property

private theorem phi_word (e : Ω → Task) (δ : Ω) (l : List (Bool × FreeGroup (Iio δ)))
    (x : Lvl δ) :
    phi e (word δ l) x.val = (ev (act δ fun a ↦ sig e a.val) (sig e δ) l x).val := by
  induction l generalizing x with
  | nil => simp [word, ev]
  | cons s l ih =>
    rw [word, map_mul, map_mul, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, phi_letter,
      ← act_phi, ih]
    rfl

private theorem upTo_le_iff (e : Ω → Task) {δ : Ω} {w : FreeGroup Ω} (hw : w ∈ upTo δ) (x : X) :
    (phi e w x).1 ≤ δ ↔ x.1 ≤ δ := by
  induction hw using Subgroup.closure_induction_left generalizing x with
  | one => simp
  | mul_left a ha y _ ih =>
    obtain ⟨a, ha, rfl⟩ := ha
    rw [map_mul, Equiv.Perm.mul_apply, phi_of]
    exact (gen_le_iff ha _ _).trans (ih x)
  | inv_mul_cancel a ha y _ ih =>
    obtain ⟨a, ha, rfl⟩ := ha
    rw [map_mul, map_inv, Equiv.Perm.mul_apply, phi_of]
    have h := gen_le_iff ha (sig e a) ((f e a)⁻¹ (phi e y x))
    rw [show gen a (sig e a) ((f e a)⁻¹ (phi e y x)) = phi e y x from
      (f e a).apply_symm_apply _] at h
    exact h.symm.trans (ih x)

private noncomputable def retr (β : Ω) : FreeGroup Ω →* FreeGroup (Iio β) :=
  FreeGroup.lift fun a ↦ if h : a < β then FreeGroup.of ⟨a, h⟩ else 1

private theorem phi_high (e : Ω → Task) {δ β : Ω} (h : δ < β) {w : FreeGroup Ω}
    (hw : w ∈ upTo δ) : incl β (retr β w) = w ∧
      ∀ u n, phi e w ⟨β, u, n⟩ = ⟨β, retr β w * u, n⟩ := by
  have hof : ∀ a ≤ δ, ∃ ha : a < β, retr β (FreeGroup.of a) = FreeGroup.of ⟨a, ha⟩ ∧
      ∀ u n, phi e (FreeGroup.of a) ⟨β, u, n⟩ = ⟨β, FreeGroup.of ⟨a, ha⟩ * u, n⟩ := by
    intro a ha
    have hab : a < β := ha.trans_lt h
    refine ⟨hab, by simp [retr, hab], fun u n ↦ ?_⟩
    rw [phi_of]
    exact (gen_gt _ (p := ⟨β, u, n⟩) hab).trans (shift_of_lt hab)
  induction hw using Subgroup.closure_induction_left with
  | one => simp
  | mul_left x hx y _ ih =>
    obtain ⟨a, ha, rfl⟩ := hx
    obtain ⟨hab, hr, hp⟩ := hof a ha
    refine ⟨by rw [map_mul, map_mul, hr, incl_of, ih.1], fun u n ↦ ?_⟩
    rw [map_mul, Equiv.Perm.mul_apply, ih.2, hp, map_mul, hr, mul_assoc]
  | inv_mul_cancel x hx y _ ih =>
    obtain ⟨a, ha, rfl⟩ := hx
    obtain ⟨hab, hr, hp⟩ := hof a ha
    refine ⟨by rw [map_mul, map_mul, map_inv, map_inv, hr, incl_of, ih.1], fun u n ↦ ?_⟩
    rw [map_mul, map_inv, Equiv.Perm.mul_apply, ih.2, Equiv.Perm.inv_def, Equiv.symm_apply_eq,
      hp, map_mul, map_inv, hr, mul_assoc, mul_inv_cancel_left]

private theorem phi_free (e : Ω → Task) {δ : Ω} {w : FreeGroup Ω} (hw : w ∈ upTo δ) {x : X}
    (hx : phi e w x = x) (h1 : w ≠ 1) : x.1 ≤ δ := by
  by_contra h
  obtain ⟨β, u, n⟩ := x
  obtain ⟨hr, hp⟩ := phi_high e (not_le.mp h) hw
  rw [hp] at hx
  have h2 : retr β w * u = u := congrArg Prod.fst (eq_of_heq (Sigma.mk.inj_iff.mp hx).2)
  have h3 : retr β w = 1 := mul_right_cancel (h2.trans (one_mul u).symm)
  exact h1 (hr.symm.trans ((congrArg (incl β) h3).trans (map_one (incl β))))

/-! ### The invariant -/

private theorem main_step (e : Ω → Task) {δ : Ω} (hI : Inv e δ) {w : FreeGroup Ω}
    (hw : w ∈ upTo δ) (h1 : w ≠ 1) :
    (∀ n m, {x ∈ Bk n | phi e w x ∈ Bk m}.Finite) ∧ {x | phi e w x = x}.Finite := by
  classical
  have hS := sig_spec e δ (step_exists e δ hI)
  set ρ := act δ (fun a ↦ sig e a.val) with hρ
  have hval : ∀ u x, (ρ u x).val = phi e (incl δ u) x.val := act_phi e δ
  have hbot : ∀ {n x}, x ∈ Bk n → x.1 ≤ δ := fun hx ↦ (Bk_fst hx).le.trans bot_le
  have hne : ∀ h0 : FreeGroup (Iio δ), incl δ h0 ≠ 1 → h0 ≠ 1 := fun h0 h h' ↦
    h (by rw [h', map_one])
  constructor
  · intro n m
    have hex : ∃ k, ∃ l h0, word δ l * incl δ h0 = w ∧ l.length = k := by
      obtain ⟨l, h0, h⟩ := exists_word hw
      exact ⟨_, l, h0, h, rfl⟩
    obtain ⟨l, h0, he, hlen⟩ := Nat.find_spec hex
    rcases eq_or_ne l [] with rfl | hl
    · rw [word, one_mul] at he
      subst he
      exact hI.almost h0 n m (Or.inl (hne h0 h1))
    have hred : l.IsChain Red := by
      by_contra h
      obtain ⟨l', h0', h, hlt⟩ := exists_shorter l h0 h
      exact Nat.find_min hex (hlen ▸ hlt) ⟨l', h0', h.trans he, rfl⟩
    refine ((hS.paths l (h0, n) (1, m) hl hred).image
      fun y ↦ (phi e (incl δ h0)).symm y.val).subset fun x hx ↦ ?_
    let x' : Lvl δ := ⟨x, hbot hx.1⟩
    refine ⟨ρ h0 x', ⟨⟨x', hx.1, rfl⟩, ?_⟩, ?_⟩
    · refine ⟨ev ρ (sig e δ) l (ρ h0 x'), ?_, by rw [show ρ 1 = 1 from map_one ρ]; rfl⟩
      change (ev ρ (sig e δ) l (ρ h0 x')).val ∈ Bk m
      rw [hρ, ← phi_word, ← hρ, hval, ← Equiv.Perm.mul_apply, ← map_mul, he]
      exact hx.2
    · change (phi e (incl δ h0)).symm (ρ h0 x').val = x
      rw [hval, Equiv.symm_apply_apply]
  · have hex : ∃ k, ∃ c ∈ upTo δ, ∃ l h0, word δ l * incl δ h0 = c * w * c⁻¹ ∧
        l.length = k := by
      obtain ⟨l, h0, h⟩ := exists_word hw
      exact ⟨_, 1, one_mem _, l, h0, by simpa using h, rfl⟩
    obtain ⟨c, hc, l, h0, he, hlen⟩ := Nat.find_spec hex
    have hconj : ∀ c' : FreeGroup Ω, c' * w * c'⁻¹ ≠ 1 := fun c' h ↦
      h1 (conj_eq_one_iff.mp h)
    have hmove : ∀ (c' : FreeGroup Ω) x, phi e w x = x →
        phi e (c' * w * c'⁻¹) (phi e c' x) = phi e c' x := by
      intro c' x hx
      rw [map_mul, map_mul, map_inv, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply,
        Equiv.Perm.inv_def, Equiv.symm_apply_apply, hx]
    rcases eq_or_ne l [] with rfl | hl
    · rw [word, one_mul] at he
      have h := hI.fixed h0 (hne h0 (he ▸ hconj c))
      rw [he] at h
      exact (h.preimage (phi e c).injective.injOn).subset fun x hx ↦ hmove c x hx
    obtain ⟨l', h0', he', hlen', hh⟩ := incl_mul_word δ h0 l 1
    replace he' : word δ l' = incl δ h0 * word δ l := by
      rw [hh hl, map_one (incl δ), mul_one, mul_one] at he'
      exact he'
    set c' := incl δ h0 * c with hc'
    have hincl : incl δ h0 ∈ upTo δ := by
      have : ∀ u : FreeGroup (Iio δ), incl δ u ∈ upTo δ := by
        intro u
        induction u using FreeGroup.induction_on with
        | one => simp
        | of a => exact incl_of δ a ▸ of_mem_upTo (le_of_lt a.property)
        | inv_of a _ =>
          rw [map_inv, incl_of]
          exact inv_mem (of_mem_upTo (le_of_lt a.property))
        | mul u v hu hv =>
          rw [map_mul]
          exact mul_mem hu hv
      exact this h0
    have hc'mem : c' ∈ upTo δ := mul_mem hincl hc
    have hw' : word δ l' = c' * w * c'⁻¹ := by
      rw [he', hc', mul_inv_rev,
        show incl δ h0 * c * w * (c⁻¹ * (incl δ h0)⁻¹) =
          incl δ h0 * (c * w * c⁻¹) * (incl δ h0)⁻¹ by simp only [mul_assoc],
        ← he]
      simp only [mul_assoc, mul_inv_cancel, mul_one]
    have hmin : ∀ (d : FreeGroup Ω), d ∈ upTo δ → ∀ m h, word δ m * incl δ h = d * w * d⁻¹ →
        l'.length ≤ m.length := by
      intro d hd m h hm
      rw [hlen', hlen]
      exact Nat.find_min' hex ⟨d, hd, m, h, hm, rfl⟩
    have hred : l'.IsChain Red := by
      by_contra h
      obtain ⟨m, h, hm, hlt⟩ := exists_shorter l' 1 h
      rw [map_one (incl δ), mul_one, hw'] at hm
      exact (hmin c' hc'mem m h hm).not_gt hlt
    have hl' : l' ≠ [] := by
      rw [Ne, ← List.length_eq_zero_iff, hlen', List.length_eq_zero_iff]
      exact hl
    have hcyc : Cyc l' := by
      refine ⟨hred, fun s hs t ht hs1 ↦ ?_⟩
      by_contra hts
      obtain ⟨t', r, hr⟩ := List.exists_cons_of_ne_nil hl'
      obtain rfl : t' = t := by simpa [hr] using ht
      rcases r.eq_nil_or_concat' with rfl | ⟨m, s', rfl⟩
      · obtain rfl : t' = s := by simpa [hr] using hs
        exact hts rfl
      obtain rfl : s' = s := by
        rw [hr, ← List.cons_append, List.getLast?_concat] at hs
        simpa using hs
      have hcancel : letter δ t'.1 * letter δ s'.1 = 1 := by
        revert hts
        cases t'.1 <;> cases s'.1 <;> simp [letter]
      have hm : word δ m * incl δ t'.2 =
          letter δ t'.1 * c' * w * (letter δ t'.1 * c')⁻¹ := by
        rw [mul_inv_rev,
          show letter δ t'.1 * c' * w * (c'⁻¹ * (letter δ t'.1)⁻¹) =
            letter δ t'.1 * (c' * w * c'⁻¹) * (letter δ t'.1)⁻¹ by simp only [mul_assoc],
          ← hw', hr]
        rw [show t' :: (m ++ [s']) = [t'] ++ m ++ [s'] from rfl, word_append, word_append]
        simp only [word, hs1, map_one, mul_one, one_mul]
        rw [← mul_assoc (letter δ t'.1) (letter δ s'.1), hcancel, one_mul]
        simp only [mul_assoc, mul_inv_cancel, mul_one]
      have h := hmin _ (mul_mem (letter_mem_upTo δ _) hc'mem) m t'.2 hm
      rw [hr] at h
      simp only [List.length_cons, List.length_append] at h
      omega
    refine ((hS.cycles l' hl' hcyc).image fun y ↦ (phi e c').symm y.val).subset fun x hx ↦ ?_
    have hxδ : x.1 ≤ δ := phi_free e hw hx h1
    let y : Lvl δ := ⟨phi e c' x, (upTo_le_iff e hc'mem x).mpr hxδ⟩
    refine ⟨y, ?_, (phi e c').symm_apply_apply x⟩
    refine Subtype.ext ?_
    rw [← phi_word, hw']
    exact hmove c' x hx

private theorem inv_all (e : Ω → Task) (γ : Ω) : Inv e γ := by
  induction γ using WellFoundedLT.induction with
  | ind γ IH =>
    have main : ∀ h : FreeGroup (Iio γ), h ≠ 1 →
        (∀ n m, {x ∈ Bk n | phi e (incl γ h) x ∈ Bk m}.Finite) ∧
          {x | phi e (incl γ h) x = x}.Finite := by
      intro h hh
      have : Nonempty (Iio γ) := by
        by_contra hc
        rw [not_nonempty_iff] at hc
        exact hh (Subsingleton.elim _ _)
      obtain ⟨δ, hδ, hmem⟩ := incl_mem_upTo h
      exact main_step e (IH δ hδ) hmem fun h1 ↦ hh (incl_injective γ (h1.trans (map_one _).symm))
    refine ⟨fun h n m hc ↦ ?_, fun h hh ↦ (main h hh).2⟩
    rcases eq_or_ne h 1 with rfl | hh
    · have hnm : n ≠ m := hc.resolve_left fun h ↦ h rfl
      refine finite_empty.subset fun x hx ↦ ?_
      refine (Bk_disjoint hnm).subset ⟨hx.1, ?_⟩
      have h := hx.2
      rw [map_one (incl γ), map_one (phi e)] at h
      exact h
    · exact (main h hh).1 n m

private theorem exists_upTo (w : FreeGroup Ω) : ∃ δ, w ∈ upTo δ := by
  induction w using FreeGroup.induction_on with
  | one => exact ⟨⊥, one_mem _⟩
  | of a => exact ⟨a, of_mem_upTo le_rfl⟩
  | inv_of a _ => exact ⟨a, inv_mem (of_mem_upTo le_rfl)⟩
  | mul u v hu hv =>
    obtain ⟨d, hu⟩ := hu
    obtain ⟨d', hv⟩ := hv
    exact ⟨max d d', mul_mem (upTo_mono (le_max_left _ _) hu) (upTo_mono (le_max_right _ _) hv)⟩

private theorem almost_global (e : Ω → Task) (w : FreeGroup Ω) (n m : ℕ) (h : w ≠ 1 ∨ n ≠ m) :
    {x ∈ Bk n | phi e w x ∈ Bk m}.Finite := by
  rcases eq_or_ne w 1 with rfl | hw
  · have hnm : n ≠ m := h.resolve_left fun h ↦ h rfl
    refine finite_empty.subset fun x hx ↦ ?_
    refine (Bk_disjoint hnm).subset ⟨hx.1, ?_⟩
    have h := hx.2
    rw [map_one (phi e)] at h
    exact h
  · obtain ⟨δ, hδ⟩ := exists_upTo w
    exact (main_step e (inv_all e δ) hδ hw).1 n m

/-! ### The topology -/

private abbrev Idx : Type := FreeGroup Ω × ℕ

private noncomputable def E (e : Ω → Task) (i : Idx) : Set X := blk (phi e) Bk i

private noncomputable def P (e : Ω → Task) (i : Idx) : Set X :=
  phi e i.1 '' {blockPt i.2 0, blockPt i.2 1}

private theorem P_subset (e : Ω → Task) (i : Idx) : P e i ⊆ E e i :=
  image_mono (by rintro x (rfl | rfl) <;> exact ⟨_, rfl⟩)

private theorem E_inter (e : Ω → Task) {i j : Idx} (h : i ≠ j) : (E e i ∩ E e j).Finite := by
  have hc : j.1⁻¹ * i.1 ≠ 1 ∨ i.2 ≠ j.2 := by
    by_contra hc
    push Not at hc
    exact h (Prod.ext (inv_mul_eq_one.mp hc.1).symm hc.2)
  refine ((almost_global e _ _ _ hc).image (phi e i.1)).subset ?_
  rintro _ ⟨⟨x, hx, rfl⟩, y, hy, he⟩
  refine ⟨x, ⟨hx, ?_⟩, rfl⟩
  rw [map_mul, map_inv, Equiv.Perm.mul_apply, ← he, Equiv.Perm.inv_def, Equiv.symm_apply_apply]
  exact hy

private def Small (e : Ω → Task) (C : Set X) : Prop :=
  ∃ F : Finset Idx, (C \ ⋃ i ∈ F, E e i).Finite

private def Closed' (e : Ω → Task) (C : Set X) : Prop :=
  C = Set.univ ∨ Small e C ∧ ∀ i, (C ∩ E e i).Infinite → P e i ⊆ C

private theorem closed_empty (e : Ω → Task) : Closed' e ∅ :=
  Or.inr ⟨⟨∅, finite_empty.subset sdiff_subset⟩, fun i hi ↦ (hi (by simp)).elim⟩

private theorem closed_sInter (e : Ω → Task) (A : Set (Set X)) (hA : ∀ C ∈ A, Closed' e C) :
    Closed' e (⋂₀ A) := by
  by_cases h : ∀ C ∈ A, C = Set.univ
  · exact Or.inl (sInter_eq_univ.mpr h)
  push Not at h
  obtain ⟨C, hC, hne⟩ := h
  obtain ⟨⟨F, hF⟩, -⟩ := (hA C hC).resolve_left hne
  refine Or.inr ⟨⟨F, hF.subset (sdiff_subset_sdiff_left (sInter_subset_of_mem hC))⟩, fun i hi ↦ ?_⟩
  refine subset_sInter fun D hD ↦ ?_
  rcases hA D hD with rfl | hD'
  · exact subset_univ _
  · exact hD'.2 i (hi.mono (inter_subset_inter_left _ (sInter_subset_of_mem hD)))

private theorem closed_union (e : Ω → Task) (A : Set X) (hA : Closed' e A) (B : Set X)
    (hB : Closed' e B) : Closed' e (A ∪ B) := by
  classical
  rcases hA with rfl | ⟨⟨F, hF⟩, hA⟩
  · exact Or.inl (univ_union _)
  rcases hB with rfl | ⟨⟨G, hG⟩, hB⟩
  · exact Or.inl (union_univ _)
  refine Or.inr ⟨⟨F ∪ G, (hF.union hG).subset ?_⟩, fun i hi ↦ ?_⟩
  · rintro x ⟨hx | hx, h⟩
    · exact Or.inl ⟨hx, fun h' ↦ h (biUnion_subset_biUnion_left
        (fun j hj ↦ Finset.mem_union_left G hj) h')⟩
    · exact Or.inr ⟨hx, fun h' ↦ h (biUnion_subset_biUnion_left
        (fun j hj ↦ Finset.mem_union_right F hj) h')⟩
  · rw [union_inter_distrib_right, infinite_union] at hi
    rcases hi with hi | hi
    · exact (hA i hi).trans subset_union_left
    · exact (hB i hi).trans subset_union_right

@[instance_reducible]
private noncomputable def top (e : Ω → Task) : TopologicalSpace X :=
  TopologicalSpace.ofClosed {C | Closed' e C} (closed_empty e) (closed_sInter e)
    (closed_union e)

private theorem isClosed_top (e : Ω → Task) (C : Set X) : IsClosed[top e] C ↔ Closed' e C := by
  rw [← @isOpen_compl_iff X C (top e)]
  change Closed' e Cᶜᶜ ↔ _
  rw [compl_compl]

private theorem closed_cover (e : Ω → Task) (F : Finset Idx) {G : Set X} (hG : G.Finite) :
    Closed' e ((⋃ i ∈ F, E e i) ∪ G) := by
  refine Or.inr ⟨⟨F, hG.subset fun x hx ↦ hx.1.resolve_left hx.2⟩, fun j hj ↦ ?_⟩
  have hjF : j ∈ F := by
    by_contra h
    refine hj (((F.finite_toSet.biUnion fun i hi ↦ E_inter e (i := i) (j := j)
      (fun hij ↦ h (hij ▸ hi))).union hG).subset ?_)
    rintro x ⟨hx | hx, hxj⟩
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
      exact Or.inl (mem_biUnion hi ⟨hxi, hxj⟩)
    · exact Or.inr hx
  exact (P_subset e j).trans ((subset_biUnion_of_mem (u := E e) hjF).trans subset_union_left)

private theorem E_countable (e : Ω → Task) (i : Idx) : (E e i).Countable :=
  (countable_range _).image _

private instance : Uncountable Ω := by
  rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_ord_toType]
  exact Cardinal.aleph0_lt_aleph_one

private instance : Uncountable X :=
  Injective.uncountable (f := fun β : Ω ↦ pt β 0) fun _ _ h ↦ congrArg Sigma.fst h

private theorem not_small_univ (e : Ω → Task) : ¬Small e Set.univ := by
  rintro ⟨F, hF⟩
  apply not_countable_univ (α := X)
  have h : (⋃ i ∈ F, E e i).Countable :=
    F.countable_toSet.biUnion fun i _ ↦ E_countable e i
  exact (h.union hF.countable).mono fun x _ ↦ by
    by_cases hx : x ∈ ⋃ i ∈ F, E e i
    · exact Or.inl hx
    · exact Or.inr ⟨mem_univ x, hx⟩

private theorem dense_top (e : Ω → Task) (A : Set X) : @Dense X (top e) A ↔ ¬Small e A := by
  let _ := top e
  constructor
  · rintro hd ⟨F, hF⟩
    have hc := (isClosed_top e _).mpr (closed_cover e F hF)
    have hsub : A ⊆ (⋃ i ∈ F, E e i) ∪ (A \ ⋃ i ∈ F, E e i) := fun x hx ↦ by
      by_cases h : x ∈ ⋃ i ∈ F, E e i
      · exact Or.inl h
      · exact Or.inr ⟨hx, h⟩
    have huniv := closure_minimal hsub hc
    rw [hd.closure_eq] at huniv
    refine not_small_univ e ⟨F, hF.subset fun x hx ↦ ?_⟩
    exact (huniv hx.1).resolve_left hx.2
  · intro h
    rw [dense_iff_closure_eq]
    rcases (isClosed_top e _).mp (isClosed_closure (s := A)) with hu | ⟨⟨F, hF⟩, -⟩
    · exact hu
    · exact (h ⟨F, hF.subset (sdiff_subset_sdiff_left subset_closure)⟩).elim

private theorem image_E (e : Ω → Task) (g : FreeGroup Ω) (i : Idx) :
    phi e g '' E e i = E e (g * i.1, i.2) := by
  simp only [E, blk, image_image, map_mul]
  rfl

private theorem image_P (e : Ω → Task) (g : FreeGroup Ω) (i : Idx) :
    phi e g '' P e i = P e (g * i.1, i.2) := by
  simp only [P, image_image, map_mul]
  rfl

private theorem closed_image (e : Ω → Task) (g : FreeGroup Ω) {C : Set X} (hC : Closed' e C) :
    Closed' e (phi e g '' C) := by
  classical
  rcases hC with rfl | ⟨⟨F, hF⟩, hC⟩
  · exact Or.inl (image_univ_of_surjective (phi e g).surjective)
  refine Or.inr ⟨⟨F.image fun i ↦ (g * i.1, i.2), (hF.image (phi e g)).subset ?_⟩, fun j hj ↦ ?_⟩
  · rintro _ ⟨⟨x, hx, rfl⟩, h⟩
    refine ⟨x, ⟨hx, fun h' ↦ h ?_⟩, rfl⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h'
    refine mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem _ hi, ?_⟩
    rw [← image_E]
    exact mem_image_of_mem _ hxi
  · obtain ⟨k, rfl⟩ : ∃ k : Idx, j = (g * k.1, k.2) :=
      ⟨(g⁻¹ * j.1, j.2), by rw [mul_inv_cancel_left]⟩
    rw [← image_E e g k, ← image_inter (phi e g).injective] at hj
    rw [← image_P e g k]
    exact image_mono (hC k fun h ↦ hj (h.image _))

private noncomputable def homeo (e : Ω → Task) (g : FreeGroup Ω) :
    @Homeomorph X X (top e) (top e) :=
  let _ := top e
  { toEquiv := phi e g
    continuous_toFun := continuous_iff_isClosed.mpr fun C hC ↦ by
      change IsClosed (phi e g ⁻¹' C)
      rw [← Equiv.image_symm_eq_preimage, ← Equiv.Perm.inv_def, ← map_inv, isClosed_top]
      exact closed_image e g⁻¹ ((isClosed_top e C).mp hC)
    continuous_invFun := continuous_iff_isClosed.mpr fun C hC ↦ by
      change IsClosed ((phi e g).symm ⁻¹' C)
      rw [← Equiv.image_eq_preimage_symm, isClosed_top]
      exact closed_image e g ((isClosed_top e C).mp hC) }

/-! ### The three properties -/

private theorem countable_bounded {s : Set Ω} (hs : s.Countable) : ∃ β, ∀ a ∈ s, a < β := by
  have h : (⋃ a ∈ s, insert a (Iio a)).Countable :=
    hs.biUnion fun a _ ↦ (Set.to_countable (Iio a)).insert a
  obtain ⟨β, hβ⟩ := (ne_univ_iff_exists_notMem _).mp
    fun hu ↦ not_countable_univ (α := Ω) (hu ▸ h)
  refine ⟨β, fun a ha ↦ lt_of_not_ge fun hle ↦ hβ (mem_biUnion ha ?_)⟩
  rcases hle.eq_or_lt with h | h
  · exact Or.inl h
  · exact Or.inr h

private theorem to_Dee (e : Ω → Task) (he : Surjective e) {A : Set X} (hA : A.Countable)
    (hd : ¬Small e A) : ∃ g, phi e g '' A = Dee := by
  obtain ⟨β, hβ⟩ := countable_bounded (hA.image Sigma.fst)
  obtain ⟨γ, hγ, ξ, hξ⟩ : ∃ γ, β < γ ∧ ∃ ξ, e γ = (⟨A, hA⟩, ξ) := by
    by_contra h
    push Not at h
    choose k hk using fun ξ : Ω ↦ he (⟨A, hA⟩, ξ)
    have hk' : Injective k := fun a b hab ↦ by
      have := (hk a).symm.trans ((congrArg e hab).trans (hk b))
      exact congrArg Prod.snd this
    have hsub : range k ⊆ insert β (Iio β) := by
      rintro _ ⟨ξ, rfl⟩
      rcases lt_trichotomy (k ξ) β with h' | h' | h'
      · exact Or.inr h'
      · exact Or.inl h'
      · exact (h _ h' ξ (hk ξ)).elim
    have hc := ((Set.to_countable (Iio β)).insert β).mono hsub
    have : Countable (range k) := hc.to_subtype
    have : Countable Ω := Injective.countable (f := fun a ↦ (⟨k a, a, rfl⟩ : range k))
      fun a b h ↦ hk' (congrArg Subtype.val h)
    exact not_countable (α := Ω) this
  have hA1 : (e γ).1.val = A := by rw [hξ]
  have hlt : ∀ p ∈ A, p.1 < γ := fun p hp ↦ (hβ _ (mem_image_of_mem _ hp)).trans hγ
  have hS := sig_spec e γ (step_exists e γ (inv_all e γ))
  set ρ := act γ (fun a ↦ sig e a.val) with hρ
  set A0 : Set (Lvl γ) := {x | x.val ∈ A} with hA0
  have hbig : Big ρ (Blocks γ) A0 := by
    classical
    intro F hF
    refine hd ⟨F.image fun i ↦ (incl γ i.1, i.2), (hF.image Subtype.val).subset ?_⟩
    rintro x ⟨hx, h⟩
    refine ⟨⟨x, (hlt x hx).le⟩, ⟨hx, fun h' ↦ h ?_⟩, rfl⟩
    obtain ⟨i, hi, y, hy, hyx⟩ := mem_iUnion₂.mp h'
    refine mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem _ hi, y.val, hy, ?_⟩
    rw [← act_phi]
    exact congrArg Subtype.val hyx
  have htarget : target e γ ρ = A0 := by
    unfold target
    rw [hA1]
    exact ite_eq_left ⟨hbig, hlt⟩
  have himage := hS.image
  rw [htarget] at himage
  refine ⟨FreeGroup.of γ, ?_⟩
  rw [phi_of]
  have hf : ∀ x : Lvl γ, f e γ x.val = (sig e γ x).val := fun x ↦ gen_le _ x.property
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    let x' : Lvl γ := ⟨x, (hlt x hx).le⟩
    have h : sig e γ x' ∈ DeeL γ := himage ▸ mem_image_of_mem _ (show x' ∈ A0 from hx)
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    rw [hf x']
    exact mem_iUnion.mpr ⟨n, hn⟩
  · intro hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    have hy' : y.1 ≤ γ := (Bk_fst hn).le.trans bot_le
    have h : (⟨y, hy'⟩ : Lvl γ) ∈ sig e γ '' A0 := himage ▸ mem_iUnion.mpr ⟨n, hn⟩
    obtain ⟨x, hx, hxy⟩ := h
    exact ⟨x.val, hx, (hf x).trans (congrArg Subtype.val hxy)⟩

private theorem cdh (e : Ω → Task) (he : Surjective e) :
    @CountableDenseHomogeneousSpace X (top e) := by
  let _ := top e
  refine ⟨fun D₁ D₂ h1 d1 h2 d2 ↦ ?_⟩
  obtain ⟨g, hg⟩ := to_Dee e he h1 ((dense_top e D₁).mp d1)
  obtain ⟨g', hg'⟩ := to_Dee e he h2 ((dense_top e D₂).mp d2)
  refine ⟨(homeo e g).trans (homeo e g').symm, ?_⟩
  change (fun x ↦ (phi e g').symm (phi e g x)) '' D₁ = D₂
  rw [← image_image (phi e g').symm, hg, ← hg', Equiv.symm_image_image]

private theorem hsep (e : Ω → Task) : @HereditarilySeparableSpace X (top e) := by
  let _ := top e
  refine ⟨fun S ↦ ?_⟩
  by_cases hS : S.Countable
  · have := hS.to_subtype
    infer_instance
  suffices ∃ T ⊆ S, T.Countable ∧ ¬Small e T by
    obtain ⟨T, hTS, hT, hsmall⟩ := this
    refine ⟨⟨Subtype.val ⁻¹' T, hT.preimage Subtype.val_injective, ?_⟩⟩
    rw [Subtype.dense_iff, image_preimage_eq_of_subset (by rwa [Subtype.range_coe]),
      ((dense_top e T).mpr hsmall).closure_eq]
    exact subset_univ _
  by_cases hI : {i | (E e i ∩ S).Infinite}.Infinite
  · let k := hI.natEmbedding
    refine ⟨⋃ n, E e (k n).val ∩ S, iUnion_subset fun n ↦ inter_subset_right,
      countable_iUnion fun n ↦ (E_countable e _).mono inter_subset_left, ?_⟩
    rintro ⟨F, hF⟩
    have hk : Injective fun n ↦ (k n).val := Subtype.val_injective.comp k.injective
    obtain ⟨n, hn⟩ := (F.finite_toSet.preimage hk.injOn).infinite_compl.nonempty
    refine (k n).property (((F.finite_toSet.biUnion fun i hi ↦
      E_inter e (i := (k n).val) (j := i) fun h ↦ hn ?_).union hF).subset fun x hx ↦ ?_)
    · change (k n).val ∈ (F : Set Idx)
      rw [h]
      exact hi
    · by_cases h : x ∈ ⋃ i ∈ F, E e i
      · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h
        exact Or.inl (mem_biUnion hi ⟨hx.1, hxi⟩)
      · exact Or.inr ⟨mem_iUnion.mpr ⟨n, hx⟩, h⟩
  · rw [not_infinite] at hI
    set U := ⋃ i ∈ {i | (E e i ∩ S).Infinite}, E e i with hU
    have hUc : U.Countable := hI.countable.biUnion fun i _ ↦ E_countable e i
    have hinf : (S \ U).Infinite := fun h ↦
      hS ((h.countable.union hUc).mono (by rw [sdiff_union_self]; exact subset_union_left))
    let k := hinf.natEmbedding
    let T := range fun n ↦ (k n).val
    have hT : T.Infinite := infinite_range_of_injective (Subtype.val_injective.comp k.injective)
    have hTS : T ⊆ S \ U := range_subset_iff.mpr fun n ↦ (k n).property
    refine ⟨T, hTS.trans sdiff_subset, countable_range _, ?_⟩
    rintro ⟨F, hF⟩
    have h : (T ∩ ⋃ i ∈ F, E e i).Infinite := by
      refine fun h ↦ hT ((h.union hF).subset fun x hx ↦ ?_)
      by_cases h' : x ∈ ⋃ i ∈ F, E e i
      · exact Or.inl ⟨hx, h'⟩
      · exact Or.inr ⟨hx, h'⟩
    rw [inter_iUnion₂] at h
    obtain ⟨i, -, hi⟩ : ∃ i ∈ F, (T ∩ E e i).Infinite := by
      by_contra hc
      push Not at hc
      exact h (F.finite_toSet.biUnion fun i hi ↦ hc i hi)
    have hiI : (E e i ∩ S).Infinite :=
      hi.mono (show T ∩ E e i ⊆ E e i ∩ S from fun x hx ↦ ⟨hx.2, (hTS hx.1).1⟩)
    obtain ⟨x, hxT, hxi⟩ := hi.nonempty
    exact (hTS hxT).2 (mem_biUnion (x := i) hiI hxi)

private theorem not_coherent (e : Ω → Task) : ¬@CoherentSpace X (top e) := by
  let _ := top e
  intro hcoh
  have : T1Space X := ⟨fun x ↦ (isClosed_top e _).mpr (by
    simpa using closed_cover e ∅ (finite_singleton x))⟩
  have hE : E e (1, 0) = Bk 0 := by simp [E, blk]
  have hP : P e (1, 0) = {blockPt 0 0, blockPt 0 1} := by simp [P]
  set p := blockPt 0 0 with hp
  set q := blockPt 0 1 with hq
  set S := Bk 0 \ {p, q} with hS
  have hpq : p ≠ q := fun h ↦ zero_ne_one (blockPt_injective h).2
  have hcompact : ∀ r ∈ ({p, q} : Set X), IsCompact (insert r S) := by
    intro r hr
    refine isCompact_of_finite_subcover fun U hU hcover ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcover (mem_insert r S))
    have hfin : (S \ U i₀).Finite := by
      by_contra h
      rcases (isClosed_top e _).mp (hU i₀).isClosed_compl with hu | ⟨-, hm⟩
      · exact (show r ∈ (U i₀)ᶜ from hu ▸ mem_univ r) hi₀
      · refine hm (1, 0) (Set.Infinite.mono ?_ h) (hP ▸ hr) hi₀
        intro x hx
        exact ⟨hx.2, hE ▸ hx.1.1⟩
    obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hU
      (sdiff_subset.trans ((subset_insert _ _).trans hcover))
    classical
    refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
    rw [Finset.set_biUnion_insert]
    by_cases h : x ∈ U i₀
    · exact Or.inl h
    rcases hx with rfl | hx
    · exact (h hi₀).elim
    · exact Or.inr (ht ⟨hx, h⟩)
  have hsat : ∀ K : Set X, IsSaturated K := fun K ↦
    (nhdsKer_def K).symm.trans (nhdsKer_eq_of_t1Space K)
  have hinter : insert p S ∩ insert q S = S := by
    ext x
    constructor
    · rintro ⟨rfl | h, h'⟩
      · exact h'.resolve_left hpq
      · exact h
    · exact fun h ↦ ⟨Or.inr h, Or.inr h⟩
  have hc := hcoh.isCompact_inter _ _ (hcompact p (Or.inl rfl)) (hsat _)
    (hcompact q (Or.inr rfl)) (hsat _)
  rw [hinter] at hc
  have hopen : ∀ s : S, IsOpen (Bk 0 \ {s.val})ᶜ := by
    intro s
    refine IsClosed.isOpen_compl (self := (isClosed_top e _).mpr (Or.inr ⟨⟨{(1, 0)}, ?_⟩, ?_⟩))
    · refine finite_empty.subset fun x hx ↦ hx.2 ?_
      rw [Finset.set_biUnion_singleton, hE]
      exact hx.1.1
    · intro j hj
      obtain rfl : j = (1, 0) := by
        by_contra h
        exact hj ((E_inter e (Ne.symm h)).subset fun x hx ↦ ⟨hE ▸ hx.1.1, hx.2⟩)
      rw [hP]
      intro x hx
      refine ⟨?_, fun h ↦ s.property.2 ((show x = s.val from h) ▸ hx)⟩
      rcases hx with rfl | rfl <;> exact ⟨_, rfl⟩
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover (fun s : S ↦ (Bk 0 \ {s.val})ᶜ) hopen
    fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, fun h ↦ h.2 rfl⟩
  have hSinf : S.Infinite := (Bk_infinite 0).sdiff (toFinite _)
  refine hSinf ((t.finite_toSet.image Subtype.val).subset fun x hx ↦ ?_)
  obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp (ht hx)
  refine ⟨s, hs, ?_⟩
  by_contra h
  exact hxs ⟨hx.1, Ne.symm h⟩

/-! ### The bookkeeping under the continuum hypothesis -/

private theorem exists_tasks (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ e : Ω → Task, Surjective e := by
  have hΩ : #Ω = Cardinal.aleph 1 := Cardinal.mk_ord_toType _
  have hX : #X ≤ Cardinal.aleph 1 := by
    have : ∀ β : Ω, ∃ g : FreeGroup (Iio β) × ℕ → ℕ, Injective g := fun β ↦
      Countable.exists_injective_nat _
    choose g hg using this
    have h : Injective fun x : X ↦ (x.1, g x.1 x.2) := by
      rintro ⟨a, u⟩ ⟨b, v⟩ h
      obtain ⟨rfl, h2⟩ := Prod.mk.inj h
      exact congrArg (Sigma.mk a) (hg a h2)
    refine (Cardinal.mk_le_of_injective h).trans_eq ?_
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hΩ, Cardinal.mk_nat,
      Cardinal.mul_aleph0_eq aleph0_le_aleph_one']
  have hcount : #{t : Set X // t.Countable} ≤ Cardinal.aleph 1 := by
    have h : #{t : Set X // t.Countable} = #{t : Set X // #t ≤ ℵ₀} :=
      Cardinal.mk_congr (Equiv.subtypeEquivRight fun t ↦ Cardinal.le_aleph0_iff_set_countable.symm)
    rw [h]
    refine (Cardinal.mk_bounded_set_le X ℵ₀).trans ?_
    refine (Cardinal.power_le_power_right
      (max_le hX aleph0_le_aleph_one')).trans_eq ?_
    rw [← ch, Cardinal.continuum_power_aleph0]
  have hT : #Task ≤ #Ω := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hΩ]
    exact (mul_le_mul' hcount le_rfl).trans_eq (Cardinal.mul_eq_self aleph0_le_aleph_one')
  obtain ⟨k⟩ := hT
  have : Nonempty Task := ⟨(⟨∅, countable_empty⟩, ⊥)⟩
  exact ⟨invFun k, invFun_surjective k.injective⟩

private theorem example_exists (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CountableDenseHomogeneousSpace Y ∧
      HereditarilySeparableSpace Y ∧ ¬CoherentSpace Y := by
  obtain ⟨e, he⟩ := exists_tasks ch
  exact ⟨X, top e, cdh e he, hsep e, not_coherent e⟩

/-- Under the continuum hypothesis there is a countable dense homogeneous, hereditarily separable
space which is not coherent. -/
theorem proved7957 (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier7957 :=
  example_exists ch

/-- Under the continuum hypothesis there is a countable dense homogeneous, separable space which
is not coherent. -/
theorem proved8582 (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrontierMined.Curated100Frontier8582 := by
  obtain ⟨Y, t, h1, h2, h3⟩ := example_exists ch
  refine ⟨Y, t, h1, ?_, h3⟩
  have := h2.out Set.univ
  exact isSeparable_univ_iff.mp (.of_subtype Set.univ)

end TopologyByExample.OpenProblems.Resolved.TbeOp7957
