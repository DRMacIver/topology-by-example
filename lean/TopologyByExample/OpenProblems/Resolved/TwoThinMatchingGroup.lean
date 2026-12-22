/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import all TopologyByExample.OpenProblems.Resolved.CoarseMatchingCH
import TopologyByExample.Spaces.TinyBundle005

/-!
# A two-thin permutation group under CH

Assign each finite colouring its own almost-disjoint support. An infinite
matching inside a monochromatic part of that support defeats the colouring.
Any finite list of words uses finitely many matchings whose supports are
pairwise disjoint away from finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TwoThinMatchingGroup

open QagtPartQ3

private theorem matching (A : Set ℕ) (ha : A.Infinite) :
    ∃ p : Equiv.Perm ℕ, Function.Involutive p ∧
      {x | p x ≠ x}.Infinite ∧ ∀ x, p x ≠ x → x ∈ A := by
  classical
  obtain ⟨f, hf, hm, _⟩ := CoarseMatchingCH.select (fun _ => A) (fun _ => ha) ∅ ⟨0, by simp⟩
  let t (n : ℕ) := if n % 2 = 0 then n + 1 else n - 1
  have ht : Function.Involutive t := by
    intro n
    unfold t
    split_ifs <;> omega
  let e : Equiv.Perm ℕ := ⟨t, t, ht, ht⟩
  let b := Equiv.ofInjective f hf
  let p := e.extendDomain b
  have hp (n : ℕ) : p (f n) = f (t n) := e.extendDomain_apply_image b n
  have fix (x : ℕ) (hx : x ∉ range f) : p x = x :=
    e.extendDomain_apply_not_subtype b hx
  refine ⟨p, ?_, (infinite_range_of_injective hf).mono ?_, ?_⟩
  · intro x
    by_cases hx : x ∈ range f
    · obtain ⟨n, rfl⟩ := hx
      rw [hp, hp, ht n]
    · rw [fix x hx, fix x hx]
  · rintro _ ⟨n, rfl⟩ hn
    have eq := hf ((hp n).symm.trans hn)
    unfold t at eq
    split_ifs at eq <;> omega
  · intro x hx
    obtain ⟨n, rfl⟩ := show x ∈ range f from by_contra (fun h => hx (fix x h))
    exact hm n

private theorem subcolor (A : Set ℕ) (ha : A.Infinite) (f : ℕ → ℕ) :
    ∃ D : Set ℕ, D ⊆ A ∧ D.Infinite ∧
      ∀ k : ℕ, (∀ x, f x < k) → ∀ x ∈ D, ∀ y ∈ D, f x = f y := by
  by_cases h : ∃ k : ℕ, ∀ x, f x < k
  · obtain ⟨k, hk⟩ := h
    have hex : ∃ n : Fin k, {x ∈ A | f x = n.val}.Infinite := by
      by_contra! hn
      apply ha
      exact (finite_iUnion hn).subset (fun x hx =>
        mem_iUnion.mpr ⟨⟨f x, hk x⟩, hx, rfl⟩)
    obtain ⟨n, hn⟩ := hex
    exact ⟨{x ∈ A | f x = n.val}, fun _ hx => hx.1, hn, fun _ _ _ hx _ hy => hx.2.trans hy.2.symm⟩
  exact ⟨A, Subset.rfl, ha, fun k hk => (h ⟨k, hk⟩).elim⟩

private theorem used {I : Type} (p : I → Equiv.Perm ℕ)
    (hp : ∀ i, Function.Involutive (p i)) (g : Equiv.Perm ℕ)
    (hg : g ∈ Subgroup.closure (range p)) :
    ∃ S : Finset I, ∀ D : Set ℕ, (∀ i ∈ S, MapsTo (p i) D D) →
      MapsTo g D D ∧ MapsTo g.symm D D := by
  classical
  induction hg using Subgroup.closure_induction with
  | mem g hg =>
    obtain ⟨i, rfl⟩ := hg
    refine ⟨{i}, fun D hd => ⟨hd i (by simp), ?_⟩⟩
    intro x hx
    have h : (p i).symm x = p i x := (p i).injective (by rw [Equiv.apply_symm_apply, hp i x])
    rw [h]
    exact hd i (by simp) hx
  | one => exact ⟨∅, fun _ _ => ⟨fun _ h => h, fun _ h => h⟩⟩
  | mul g h _ _ ih ik =>
    obtain ⟨S, hS⟩ := ih
    obtain ⟨T, hT⟩ := ik
    refine ⟨S ∪ T, fun D hd => ?_⟩
    have a := hS D (fun i hi => hd i (Finset.mem_union_left _ hi))
    have b := hT D (fun i hi => hd i (Finset.mem_union_right _ hi))
    exact ⟨a.1.comp b.1, b.2.comp a.2⟩
  | inv g _ ih =>
    obtain ⟨S, hS⟩ := ih
    exact ⟨S, fun D hd => ⟨(hS D hd).2, (hS D hd).1⟩⟩

private theorem twoThin {I : Type} (p : I → Equiv.Perm ℕ)
    (hp : ∀ i, Function.Involutive (p i))
    (had : ∀ i j, i ≠ j → {x | p i x ≠ x ∧ p j x ≠ x}.Finite) :
    IsMThinFinitary (permGroupCoarse (Subgroup.closure (range p))) 2 Set.univ := by
  classical
  rintro E ⟨F, hF⟩
  let G := Subgroup.closure (range p)
  choose S hS using fun g : G => used p hp g.val g.property
  let T := F.biUnion S
  have hev : ∀ᶠ x in cofinite, ∀ i ∈ T, ∀ j ∈ T, p i x ≠ x → p j x ≠ x → i = j := by
    refine T.eventually_all.mpr fun i _ => T.eventually_all.mpr fun j _ => ?_
    by_cases h : i = j
    · exact Eventually.of_forall fun _ _ _ => h
    exact (had i j h).eventually_cofinite_notMem.mono fun _ hn hi hj =>
      (hn ⟨hi, hj⟩).elim
  have hev' : ∀ᶠ x in cofinite, ∀ j ∈ T, ∀ i ∈ T, p i (p j x) ≠ p j x →
      p j (p j x) ≠ p j x → i = j := by
    refine T.eventually_all.mpr fun j hj => ?_
    exact ((p j).injective.tendsto_cofinite.eventually hev).mono
      fun _ hh i hi => hh i hi j hj
  have hb := eventually_cofinite.mp (hev.and hev')
  refine ⟨hb.toFinset, fun x _ hx => ?_⟩
  rw [Finite.mem_toFinset, mem_ofPred, not_not] at hx
  obtain ⟨hx, hx'⟩ := hx
  have pair : ∃ y, ∀ i ∈ T, MapsTo (p i) {x, y} {x, y} := by
    by_cases h : ∃ j ∈ T, p j x ≠ x
    · obtain ⟨j, hj, hjx⟩ := h
      refine ⟨p j x, fun i hi => ?_⟩
      by_cases hij : i = j
      · subst i
        rintro z (rfl | hz)
        · exact Or.inr rfl
        change z = p j x at hz
        exact Or.inl ((congrArg (p j) hz).trans (hp j x))
      have hix : p i x = x := by_contra fun hn => hij (hx i hi j hj hn hjx)
      have hiy : p i (p j x) = p j x := by
        by_contra hn
        exact hij (hx' j hj i hi hn fun he => hjx ((p j).injective he))
      rintro z (rfl | hz)
      · exact Or.inl hix
      change z = p j x at hz
      exact Or.inr ((congrArg (p i) hz).trans hiy)
    · push Not at h
      exact ⟨x, fun i hi z hz => by simpa [show z = x by simpa using hz] using h i hi⟩
  obtain ⟨y, hy⟩ := pair
  have sub : {y ∈ Set.univ | (x, y) ∈ E} ⊆ {x, y} := by
    rintro z ⟨_, hz⟩
    rcases hF hz with h | ⟨g, hg, h⟩
    · exact Or.inl (Eq.symm h)
    change g.val x = z at h
    rw [← h]
    exact (hS g _ (fun i hi => hy i (Finset.mem_biUnion.mpr ⟨g, hg, hi⟩))).1 (Or.inl rfl)
  have hf := (finite_singleton y).insert x
  exact ⟨hf.subset sub, (ncard_le_ncard sub hf).trans
    ((ncard_insert_le x {y}).trans (by simp))⟩

/-- CH gives the subgroup requested in TBE-OP-3282. -/
public theorem op3282 (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BanakhProtasovSubgroupSizeAlephOneTwoThinNotFiniteThin := by
  classical
  have hi : #(ℕ → ℕ) = 𝔠 := by rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]
  obtain ⟨b⟩ := Cardinal.eq.mp (show #(ℕ → ℕ) = #(ℕ → Bool) by
    rw [hi, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0])
  choose D hd hinf hcolor using fun f : ℕ → ℕ =>
    subcolor _ (Ellentuck.branch (b f)).property f
  choose p hp hm hs using fun f => matching _ (hinf f)
  have had (i j : ℕ → ℕ) (hij : i ≠ j) : {x | p i x ≠ x ∧ p j x ≠ x}.Finite :=
    (Ellentuck.finite_inter_branch (b.injective.ne hij)).subset fun x hx =>
      ⟨hd i (hs i x hx.1), hd j (hs j x hx.2)⟩
  let G := Subgroup.closure (range p)
  let gen (i : ℕ → ℕ) : G := ⟨p i, Subgroup.subset_closure (mem_range_self _)⟩
  refine ⟨G, ?_, twoThin p hp had, ?_⟩
  · have hj : Function.Injective gen := by
      intro i j he
      have he' : p i = p j := congrArg Subtype.val he
      by_contra hn
      exact hm i ((had i j hn).subset (fun x hx => ⟨hx, by rwa [← he']⟩))
    rw [← hc, ← hi]
    exact le_antisymm
      (mk_le_of_injective (f := fun g : G => (g.val : ℕ → ℕ))
        fun _ _ h => Subtype.ext (Equiv.ext (congrFun h))) (mk_le_of_injective hj)
  · rintro ⟨k, T, cov, thin⟩
    choose c hcov using fun x : ℕ => mem_iUnion.mp (cov.symm.subset (mem_univ x))
    let f (x : ℕ) := (c x).val
    obtain ⟨z, hz⟩ := (hm f).nonempty
    have hmono (x : ℕ) (hx : p f x ≠ x) : x ∈ T (c z) := by
      have he : c x = c z := Fin.ext (hcolor f k (fun n => (c n).isLt)
        x (hs f x hx) z (hs f z hz))
      rw [← he]
      exact hcov x
    let E := {q : ℕ × ℕ | q.1 = q.2 ∨ p f q.1 = q.2}
    have he : E ∈ permGroupCoarse G := by
      refine ⟨{gen f}, fun q h => ?_⟩
      exact h.imp_right fun hq => ⟨gen f, by simp, hq⟩
    obtain ⟨B, hB⟩ := thin (c z) E he
    obtain ⟨x, hx, hb⟩ := (hm f).exists_notMem_finite B.finite_toSet
    obtain ⟨hfin, hle⟩ := hB x (hmono x hx) hb
    exact hx ((ncard_le_one hfin).mp hle
      (p f x) ⟨hmono _ (fun h => hx ((p f).injective h)), Or.inr rfl⟩
      x ⟨hmono _ hx, Or.inl rfl⟩)

end TopologyByExample.OpenProblems.Resolved.TwoThinMatchingGroup
