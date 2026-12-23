/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# The product of a Baire space and a strongly Choquet space

Such a product is a Baire space. Given dense open sets in the product, we build maximal disjoint
families of open sets in the Baire factor, each member carrying a partial play of the strong
Choquet game on the other factor. A point of the Baire factor lying in a member of every family
determines an infinite play, and the winning strategy gives the other coordinate.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.BaireChoquet

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An open set of the first factor with a play on the second. -/
private abbrev Cell (X Y : Type*) := Set X × (ℕ → Y × Set Y)

/-- The move at round `n` marks a neighbourhood. -/
private def Valid (n : ℕ) (c : Cell X Y) : Prop :=
  IsOpen c.1 ∧ c.1.Nonempty ∧ (c.2 n).2 ∈ 𝓝 (c.2 n).1

variable (V : (n : ℕ) → (Fin n → Y × Set Y) → Y × Set Y → Set Y) (D : ℕ → Set (X × Y))

/-- The cell `d` prolongs the play of `c` by one legal move and refines `D n`. -/
private def Child (n : ℕ) (c d : Cell X Y) : Prop :=
  Valid (n + 1) d ∧ d.1 ⊆ c.1 ∧ (∀ i ≤ n, d.2 i = c.2 i) ∧
    (d.2 (n + 1)).2 ⊆ V n (past c.2 n) (c.2 n) ∧ d.1 ×ˢ (d.2 (n + 1)).2 ⊆ D n

variable {V D}

private theorem exists_child (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)
    (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, Dense (D n)) {n : ℕ} {c : Cell X Y} (hc : Valid n c)
    {O : Set X} (hO : IsOpen O) (hn : (O ∩ c.1).Nonempty) :
    ∃ d, Child V D n c d ∧ d.1 ⊆ O := by
  classical
  let W := interior (V n (past c.2 n) (c.2 n))
  have hW : (c.2 n).1 ∈ W := mem_interior_iff_mem_nhds.mpr (hv n _ _ hc.2.2).1
  obtain ⟨⟨x, y⟩, ⟨hx, hy⟩, hxy⟩ := (hd n).inter_open_nonempty _
    ((hO.inter hc.1).prod isOpen_interior) (hn.prod ⟨_, hW⟩)
  obtain ⟨A, B, hA, hB, hxA, hyB, hs⟩ := isOpen_prod_iff.mp (ho n) x y hxy
  refine ⟨(A ∩ (O ∩ c.1), update c.2 (n + 1) (y, B ∩ W)), ⟨⟨hA.inter (hO.inter hc.1),
    ⟨x, hxA, hx⟩, ?_⟩, fun _ h ↦ h.2.2, fun i hi ↦ update_of_ne (by omega) _ _, ?_, ?_⟩,
    fun _ h ↦ h.2.1⟩
  · simpa only [update_self] using (hB.inter isOpen_interior).mem_nhds ⟨hyB, hy⟩
  · simpa using inter_subset_right.trans interior_subset
  · simpa using (prod_mono inter_subset_left inter_subset_left).trans hs

/-- The members of `L` meet each nonempty open subset of `U`. -/
private def Fills (U : Set X) (L : Set (Cell X Y)) : Prop :=
  ∀ O, IsOpen O → (O ∩ U).Nonempty → ∃ c ∈ L, (O ∩ c.1).Nonempty

private theorem refine_level (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)
    (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, Dense (D n)) {U : Set X} (n : ℕ) (L : Set (Cell X Y))
    (hc : ∀ c ∈ L, Valid n c) (hL : Fills U L) :
    ∃ L' : Set (Cell X Y), (∀ d ∈ L', ∃ c ∈ L, Child V D n c d) ∧
      L'.Pairwise (Disjoint on Prod.fst) ∧ Fills U L' := by
  let F := {S : Set (Cell X Y) | (∀ d ∈ S, ∃ c ∈ L, Child V D n c d) ∧
    S.Pairwise (Disjoint on Prod.fst)}
  obtain ⟨S, hS⟩ := zorn_subset F fun C hC hch ↦ ⟨⋃₀ C, ⟨fun d ⟨T, hT, hd⟩ ↦ (hC hT).1 d hd,
    (pairwise_sUnion hch.directedOn).mpr fun T hT ↦ (hC hT).2⟩,
    fun T hT ↦ subset_sUnion_of_mem hT⟩
  refine ⟨S, hS.prop.1, hS.prop.2, fun O hO hn ↦ ?_⟩
  obtain ⟨c, hcL, hcn⟩ := hL O hO hn
  obtain ⟨d, hdc, hdO⟩ := exists_child hv ho hd (hc c hcL) hO hcn
  by_contra! he
  have hdisj (e) (h : e ∈ S) : Disjoint d.1 e.1 := by
    refine disjoint_left.mpr fun x hx hx' ↦ ?_
    exact (he e h).subset ⟨hdO hx, hx'⟩
  have hm : d ∈ S := hS.le_of_ge (y := insert d S) ⟨?_, ?_⟩ (subset_insert d S) (mem_insert d S)
  · obtain ⟨x, hx⟩ := hdc.1.2.1
    exact disjoint_left.mp (hdisj d hm) hx hx
  · rintro e (rfl | h)
    exacts [⟨c, hcL, hdc⟩, hS.prop.1 e h]
  · exact hS.prop.2.insert fun e h _ ↦ ⟨hdisj e h, (hdisj e h).symm⟩

/-- The product of a Baire space and a strongly Choquet space is a Baire space. -/
theorem baireSpace_prod [BaireSpace X] [h : StronglyChoquetSpace Y] : BaireSpace (X × Y) := by
  classical
  obtain ⟨V, hv, hw⟩ := h.out
  refine ⟨fun D ho hd ↦ dense_iff_inter_open.mpr fun W hW ⟨⟨a, b⟩, hab⟩ ↦ ?_⟩
  obtain ⟨U, B, hU, hB, haU, hbB, hs⟩ := isOpen_prod_iff.mp hW a b hab
  let root : Cell X Y := (U, fun _ ↦ (b, B))
  let Level (n : ℕ) := {L : Set (Cell X Y) // (∀ c ∈ L, Valid n c) ∧ Fills U L ∧
    L.Pairwise (Disjoint on Prod.fst)}
  have step (n : ℕ) (L : Level n) :
      ∃ L' : Level (n + 1), ∀ d ∈ L'.val, ∃ c ∈ L.val, Child V D n c d := by
    obtain ⟨L', h₁, h₂, h₃⟩ := refine_level hv ho hd n L.val L.property.1 L.property.2.1
    exact ⟨⟨L', fun d hd ↦ (h₁ d hd).choose_spec.2.1, h₃, h₂⟩, h₁⟩
  choose next hnext using step
  let L : (n : ℕ) → Level n := Nat.rec ⟨{root}, by
    rintro _ rfl
    exact ⟨hU, ⟨a, haU⟩, hB.mem_nhds hbB⟩, fun O _ hn ↦ ⟨root, rfl, hn⟩,
    pairwise_singleton _ _⟩ next
  let E n := (⋃ c ∈ (L n).val, c.1) ∪ (closure U)ᶜ
  have hE (n) : IsOpen (E n) :=
    (isOpen_biUnion fun c hc ↦ ((L n).property.1 c hc).1).union isClosed_closure.isOpen_compl
  have hE' (n) : Dense (E n) := dense_iff_inter_open.mpr fun O hO ⟨x, hx⟩ ↦ by
    by_cases hc : (O ∩ U).Nonempty
    · obtain ⟨c, hc, y, hy, hy'⟩ := (L n).property.2.1 O hO hc
      exact ⟨y, hy, .inl (mem_iUnion₂.mpr ⟨c, hc, hy'⟩)⟩
    · exact ⟨x, hx, .inr fun hxc ↦ hc (mem_closure_iff.mp hxc O hO hx)⟩
  obtain ⟨x, hxU, hx⟩ := (dense_iInter_of_isOpen_nat hE hE').inter_open_nonempty U hU ⟨a, haU⟩
  have hc (n) : ∃ c ∈ (L n).val, x ∈ c.1 := by
    rcases mem_iInter.mp hx n with hc | hc
    · simpa using hc
    · exact (hc (subset_closure hxU)).elim
  choose c hcL hxc using hc
  have hchild (n) : Child V D n (c n) (c (n + 1)) := by
    obtain ⟨e, he, hce⟩ := hnext n (L n) (c (n + 1)) (hcL (n + 1))
    have : e = c n := by
      by_contra hne
      exact disjoint_left.mp ((L n).property.2.2 he (hcL n) hne) (hce.2.1 (hxc _)) (hxc n)
    exact this ▸ hce
  have hagree {i n} (hin : i ≤ n) : (c n).2 i = (c i).2 i := by
    induction n, hin using Nat.le_induction with
    | base => rfl
    | succ n hin ih => exact ((hchild n).2.2.1 i hin).trans ih
  obtain ⟨y, hy⟩ := hw (fun n ↦ (c n).2 n) (fun n ↦ ((L n).property.1 _ (hcL n)).2.2) fun n ↦ by
    have hp : past (fun n ↦ (c n).2 n) n = past (c n).2 n :=
      funext fun i ↦ (hagree i.isLt.le).symm
    rw [hp]
    exact (hchild n).2.2.2.1
  have h0 : c 0 = root := hcL 0
  refine ⟨(x, y), hs ⟨hxU, ?_⟩, mem_iInter.mpr fun n ↦ (hchild n).2.2.2.2 ⟨hxc _, hy _⟩⟩
  simpa only [h0] using hy 0

end TopologyByExample.BaireChoquet
