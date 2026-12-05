import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_10.I3_10_2
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.3. For a Hausdorff space `X`, the following are equivalent: (i) `X` is countably compact;
(ii) every locally finite indexed family of non-empty subsets of `X` is finite (counted by index, as in D1);
(iii) every locally finite indexed family of one-point subsets of `X` is finite; (iv) every infinite subset of `X`
has an accumulation point; (v) every countably infinite subset of `X` has an accumulation point. Stated as a list of
five propositions in `List.TFAE` form. -/
theorem tfae_isCountablyCompactSpace {X : Type u} [TopologicalSpace X] [T2Space X] :
    List.TFAE
      [ IsCountablyCompactSpace X,
        ∀ (S : Type u) (A : S → Set X), LocallyFiniteFamily A → (∀ s, (A s).Nonempty) → Finite S,
        ∀ (S : Type u) (A : S → Set X), LocallyFiniteFamily A → (∀ s, ∃ x : X, A s = {x}) → Finite S,
        ∀ A : Set X, A.Infinite → ∃ x : X, IsAccPt x A,
        ∀ A : Set X, A.Countable → A.Infinite → ∃ x : X, IsAccPt x A ] := by
  -- Engelking 3.10.2 gives the sequential characterisation of countable compactness.
  have hiff : IsCountablyCompactSpace X ↔ ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) →
      (∀ n, (F n).Nonempty) → (∀ n, F (n + 1) ⊆ F n) → (⋂ n, F n).Nonempty :=
    (tfae_countablyCompact_closed_fip_decreasing (X := X)).out 1 3
  tfae_have 1 → 2 := by
    intro h1 S A hA hne
    by_contra hS
    have hinfS : Infinite S := not_finite_iff_infinite.1 hS
    have hgl : LocallyFinite (fun n : ℕ => closure (A (Infinite.natEmbedding S n))) :=
      ((locallyFiniteFamily_iff.1 hA).comp_injective (Infinite.natEmbedding S).injective).closure
    have hcl : ∀ n, IsClosed (⋃ j : Set.Ici n, closure (A (Infinite.natEmbedding S j.1))) := by
      intro n
      exact (hgl.comp_injective Subtype.val_injective).isClosed_iUnion (fun _ => isClosed_closure)
    have hne' : ∀ n, (⋃ j : Set.Ici n, closure (A (Infinite.natEmbedding S j.1))).Nonempty := by
      intro n
      obtain ⟨y, hy⟩ := hne (Infinite.natEmbedding S n)
      exact ⟨y, Set.mem_iUnion.2 ⟨⟨n, Set.mem_Ici.2 le_rfl⟩, subset_closure hy⟩⟩
    have hdec : ∀ n, (⋃ j : Set.Ici (n + 1), closure (A (Infinite.natEmbedding S j.1))) ⊆
        ⋃ j : Set.Ici n, closure (A (Infinite.natEmbedding S j.1)) := by
      intro n x hx
      obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hx
      exact Set.mem_iUnion.2 ⟨⟨j.1, le_trans (Nat.le_succ n) (Set.mem_Ici.1 j.2)⟩, hj⟩
    obtain ⟨x, hx⟩ := hiff.1 h1
      (fun n => ⋃ j : Set.Ici n, closure (A (Infinite.natEmbedding S j.1))) hcl hne' hdec
    obtain ⟨t, ht, hfin⟩ := hgl x
    obtain ⟨M, hM⟩ := hfin.bddAbove
    have hxt : x ∈ t := mem_of_mem_nhds ht
    have hx' := Set.mem_iInter.1 hx (M + 1)
    obtain ⟨⟨j, hj⟩, hxj⟩ := Set.mem_iUnion.1 hx'
    have hjM : j ≤ M :=
      hM (show j ∈ {i | (closure (A (Infinite.natEmbedding S i)) ∩ t).Nonempty} from ⟨x, hxj, hxt⟩)
    have hj' := Set.mem_Ici.1 hj
    omega
  tfae_have 2 → 3 := by
    intro h2 S A hA hsing
    exact h2 S A hA (fun s => by
      obtain ⟨x, hx⟩ := hsing s
      exact ⟨x, by rw [hx]; exact Set.mem_singleton x⟩)
  tfae_have 3 → 4 := by
    intro h3 A hinf
    by_contra hno
    simp only [not_exists] at hno
    have hloc : LocallyFiniteFamily (fun s : ↥A => ({(s : X)} : Set X)) := by
      intro x
      refine ⟨(closure (A \ {x}))ᶜ, ⟨isClosed_closure.isOpen_compl, hno x⟩, ?_⟩
      have key : ∀ s : ↥A, (s : X) ∈ (closure (A \ {x}))ᶜ → (s : X) = x := by
        intro s hs
        by_contra hne
        exact hs (subset_closure ⟨s.2, hne⟩)
      apply Set.Subsingleton.finite
      rintro a ⟨y, hyV, hy⟩ b ⟨z, hzV, hz⟩
      have ha : (a : X) = x := key a (by
        have := Set.mem_singleton_iff.1 hy
        rw [← this]
        exact hyV)
      have hb : (b : X) = x := key b (by
        have := Set.mem_singleton_iff.1 hz
        rw [← this]
        exact hzV)
      exact Subtype.ext (ha.trans hb.symm)
    have hfin : Finite ↥A := h3 (↥A) (fun s : ↥A => ({(s : X)} : Set X)) hloc
      (fun s => ⟨(s : X), rfl⟩)
    exact hinf (Set.finite_coe_iff.1 hfin)
  tfae_have 4 → 5 := by
    intro h4 A _ hinf
    exact h4 A hinf
  tfae_have 5 → 1 := by
    intro h5
    by_contra hnc
    have h3' : ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ (∀ n, (F n).Nonempty) ∧
        (∀ n, F (n + 1) ⊆ F n) ∧ ¬ (⋂ n, F n).Nonempty := by
      by_contra hcon
      exact hnc (hiff.2 fun F hF hN hD => Classical.byContradiction fun hE => hcon ⟨F, hF, hN, hD, hE⟩)
    obtain ⟨F, hcl, hne, hdec, hnot⟩ := h3'
    have hanti : Antitone F := antitone_nat_of_succ_le hdec
    choose x hx using hne
    have hinfA : (Set.range x).Infinite := by
      intro hfin
      have : Finite (Set.range x) := hfin.to_subtype
      let f : ℕ → Set.range x := fun n => ⟨x n, n, rfl⟩
      obtain ⟨y, hy⟩ := Finite.exists_infinite_fiber f
      have hyinf : (f ⁻¹' {y}).Infinite := Set.infinite_coe_iff.1 hy
      apply hnot
      refine ⟨(y : X), Set.mem_iInter.2 fun n => ?_⟩
      obtain ⟨m, hm, hnm⟩ := hyinf.exists_gt n
      have hxm : x m = (y : X) := congrArg Subtype.val hm
      have hmem := hanti hnm.le (hx m)
      rw [hxm] at hmem
      exact hmem
    have hacc : ∀ p : X, ¬ IsAccPt p (Set.range x) := by
      intro p hAcc0
      have hp : p ∉ ⋂ n, F n := fun h => hnot ⟨p, h⟩
      obtain ⟨i, hi⟩ : ∃ i, p ∉ F i := by
        by_contra hc
        simp only [not_exists, not_not] at hc
        exact hp (Set.mem_iInter.2 hc)
      have : T1Space X := T2Space.t1Space
      have hRfin : ((x '' Set.Iio i) \ {p}).Finite :=
        ((Set.finite_Iio i).image x).subset Set.sdiff_subset
      have hUopen : IsOpen ((F i)ᶜ ∩ ((x '' Set.Iio i) \ {p})ᶜ) :=
        (hcl i).isOpen_compl.inter hRfin.isClosed.isOpen_compl
      have hpU : p ∈ ((F i)ᶜ ∩ ((x '' Set.Iio i) \ {p})ᶜ) :=
        ⟨hi, fun h => h.2 (Set.mem_singleton p)⟩
      have hsub : Set.range x ∩ ((F i)ᶜ ∩ ((x '' Set.Iio i) \ {p})ᶜ) ⊆ {p} := by
        rintro _ ⟨⟨j, rfl⟩, hyU⟩
        by_cases hj : i ≤ j
        · exact absurd (hanti hj (hx j)) hyU.1
        · have hjlt : j < i := not_le.1 hj
          by_contra hne2
          exact hyU.2 ⟨⟨j, Set.mem_Iio.2 hjlt, rfl⟩, hne2⟩
      have hdisj : closure (Set.range x \ {p}) ⊆ ((F i)ᶜ ∩ ((x '' Set.Iio i) \ {p})ᶜ)ᶜ := by
        apply closure_minimal
        · intro y hy hyU
          exact hy.2 (hsub ⟨hy.1, hyU⟩)
        · exact hUopen.isClosed_compl
      exact hdisj hAcc0 hpU
    obtain ⟨p, hp⟩ := h5 (Set.range x) (Set.countable_range x) hinfA
    exact hacc p hp
  tfae_finish

end Engelking
