/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.CpMonolithicNetwork
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CpCountability
import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace
import TopologyByExample.OpenProblems.Resolved.CountableRecursion
import TopologyByExample.OpenProblems.Resolved.LindelofDiscrete
import TopologyByExample.OpenProblems.Resolved.LindelofTightness
import all TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems

/-!
# Lindelöf spaces of functions on separable compact spaces under the proper forcing axiom

Under the proper forcing axiom, if `X` is a separable compact Hausdorff space, then every Lindelöf
subspace of `C_p(X)` has a countable network. This is a theorem of O. Okunev and E. Reznichenko.

It suffices to show that a separable compact space `K` with a Lindelöf space `L` of continuous
functions that separates its points is already separated by countably many members of `L`. If not,
choose `y α ∈ L` and `(a α, b α) ∈ K × K` for `α < ω₁` such that `y α` separates `a α` from `b α`
while no `y β` with `β < α` does. The space `K × K` is countably tight by a theorem of
Arhangel'skii, and the sequence of pairs is right separated by the open sets on which the
difference of the two values of `y α` is large. By an argument of Szentmiklóssy, Martin's axiom
for `ℵ₁` gives an uncountable set of indices such that `y α` nearly agrees at `a β` and `b β` for
all distinct `α` and `β` in the set. This is impossible in a Lindelöf space of functions.

## References

* O. Okunev and E. Reznichenko, *A note on surlindelöf spaces*, Topology Proc. 31 (2007), 667–675.
* Z. Szentmiklóssy, *S-spaces and L-spaces under Martin's axiom*, Colloq. Math. Soc. János Bolyai
  23 (1980), 1139–1145.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function Cardinal
open TopologyByExample.CompactHausdorff

namespace TopologyByExample.OpenProblems.Resolved.LindelofNetwork

variable {K L : Type} [TopologicalSpace K] [CompactSpace K] [SeparableSpace K]
  [TopologicalSpace L] [LindelofSpace L]

/-- Under the proper forcing axiom, countably many members of a Lindelöf space of continuous
functions on a separable compact space separate the points if all members do. -/
private theorem exists_countable (hP : SetTheory.PFA) (φ : L → K → ℝ) (hφ : ∀ l, Continuous (φ l))
    (hφ' : ∀ k, Continuous fun l ↦ φ l k) (hs : ∀ a b, (∀ l, φ l a = φ l b) → a = b) :
    ∃ E : Set L, E.Countable ∧ ∀ a b, (∀ l ∈ E, φ l a = φ l b) → a = b := by
  classical
  have hMA := SetTheory.martinsAxiomKappa_alephOne_of_pfa hP
  by_contra! h
  obtain ⟨f, hf⟩ := CountableRecursion.exists_seq (fun (s : Set (L × K × K)) q ↦
      (∀ r ∈ s, φ r.1 q.2.1 = φ r.1 q.2.2) ∧ φ q.1 q.2.1 ≠ φ q.1 q.2.2) fun s hsc ↦ by
    obtain ⟨a, b, hab, hne⟩ := h (Prod.fst '' s) (hsc.image _)
    obtain ⟨l, hl⟩ : ∃ l, φ l a ≠ φ l b := by
      by_contra! h
      exact hne (hs a b h)
    exact ⟨(l, a, b), fun r hr ↦ hab _ (mem_image_of_mem _ hr), hl⟩
  let D (α : OmegaOne) (p : K × K) : ℝ := |φ (f α).1 p.1 - φ (f α).1 p.2|
  have hDc (α) : Continuous (D α) :=
    (((hφ _).comp continuous_fst).sub ((hφ _).comp continuous_snd)).abs
  have hD (α) : 0 < D α (f α).2 := abs_pos.mpr (sub_ne_zero.mpr (hf α).2)
  have hD0 {α β} (hαβ : α < β) : D α (f β).2 = 0 := by
    change |φ (f α).1 (f β).2.1 - φ (f α).1 (f β).2.2| = 0
    rw [(hf β).1 _ (mem_image_of_mem f hαβ), sub_self, abs_zero]
  choose n hn using fun α ↦ exists_nat_one_div_lt (half_pos (hD α))
  let c (m : ℕ) : ℝ := 1 / ((m : ℝ) + 1)
  have hc (m) : 0 < c m := Nat.one_div_pos_of_nat
  let U (α : OmegaOne) : Set (K × K) := {p | c (n α) / 2 < D α p}
  let B (α : OmegaOne) (_ : ℕ) : Set (K × K) := {p | c (n α) < D α p}
  have : T2Space K := T2Space.of_injective_continuous (f := fun k l ↦ φ l k)
    (fun a b hab ↦ hs a b (congrFun hab)) (continuous_pi hφ)
  have : CountablyTightSpace K := LindelofTightness.countablyTightSpace_of_pfa hP φ hφ hφ' hs
  have : CountablyTightSpace (K × K) := product_countablyTight_of_compact_t2
  have hccc : SetTheory.CCC (SzentCond (fun α ↦ (f α).2) B) := by
    refine szentCond_ccc (U := U) (fun α ↦ isOpen_lt continuous_const (hDc α))
      (fun α β hαβ hm ↦ ?_) fun α _ ↦ ?_
    · exact (hD0 hαβ ▸ hm : c (n α) / 2 < 0).not_gt (half_pos (hc _))
    · refine (closure_minimal (t := {p | c (n α) ≤ D α p}) (fun _ hp ↦ le_of_lt (a := c (n α)) hp)
        (isClosed_le continuous_const (hDc α))).trans fun p hp ↦ ?_
      exact (half_lt_self (hc _)).trans_le hp
  obtain ⟨F, hF, hFc⟩ := SetTheory.exists_uncountable_centred_of_martinsAxiom hMA hccc
    fun α ↦ ⟨{α}, fun _ ↦ 0, fun _ _ ↦ rfl, fun a ha b hb hab ↦ by
      rw [Finset.mem_singleton] at ha hb
      exact absurd hab (by rw [ha, hb]; exact lt_irrefl α)⟩
  have hsmall {α β} (hα : α ∈ F) (hβ : β ∈ F) (hne : α ≠ β) : D β (f α).2 ≤ c (n β) := by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · obtain ⟨p, hp⟩ := hFc {α, β} (by simp [insert_subset_iff, hα, hβ])
      have hpα := (hp α (by simp)).1 (Finset.mem_singleton_self α)
      have hpβ := (hp β (by simp)).1 (Finset.mem_singleton_self β)
      exact not_lt.mp fun h ↦ p.hsep α hpα β hpβ hlt (subset_closure h)
    · exact (hD0 hgt).trans_le (hc _).le
  obtain ⟨m, hm⟩ : ∃ m, ¬ (F ∩ {α | n α = m}).Countable := by
    by_contra! h
    have hsub : F ⊆ ⋃ m, F ∩ {α | n α = m} := fun α hα ↦ mem_iUnion.mpr ⟨n α, hα, rfl⟩
    exact hF ((countable_iUnion h).mono hsub)
  refine hm (countable_coe_iff.mp (LindelofDiscrete.countable_of_separated hMA ?_ φ hφ hφ'
    (fun i : (F ∩ {α | n α = m} : Set OmegaOne) ↦ (f i.val).1) (fun i ↦ (f i.val).2.1)
    (fun i ↦ (f i.val).2.2) (hc m) (fun i ↦ ?_) fun i j hij ↦ ?_))
  · refine (mk_subtype_le _).trans (le_of_eq ?_)
    change #(Ordinal.omega.{0} 1).ToType = ℵ₁
    rw [mk_toType, Ordinal.card_omega]
  · have h1 := hn i.val
    have h2 : n i.val = m := i.property.2
    have h3 := hD i.val
    rw [h2] at h1
    change c m ≤ D i.val (f i.val).2
    change c m < D i.val (f i.val).2 / 2 at h1
    linarith
  · have h1 := hn i.val
    have h2 : n i.val = m := i.property.2
    have h3 : n j.val = m := j.property.2
    have h4 := hsmall i.property.1 j.property.1 (Subtype.coe_ne_coe.mpr hij)
    rw [h2] at h1
    rw [h3] at h4
    exact h4.trans h1.le

/-- **Okunev–Reznichenko.** Under the proper forcing axiom, every Lindelöf space of continuous
functions on a separable compact space has a countable network. -/
public theorem hasCountableNetwork {X : Type} [TopologicalSpace X] [CompactSpace X]
    [SeparableSpace X] (hP : SetTheory.PFA) (Y : Set (CpSpace X)) [LindelofSpace Y] :
    HasCountableNetwork Y := by
  have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  let e (x : X) (l : Y) : ℝ := l.val.val x
  have he : Continuous e := continuous_pi fun l ↦ l.val.property
  let K := range e
  let q : X → K := rangeFactorization e
  have hq : Continuous q := he.subtype_mk _
  have : CompactSpace K := isCompact_iff_compactSpace.mp (isCompact_range he)
  have : SeparableSpace K := rangeFactorization_surjective.denseRange.separableSpace hq
  let φ (l : Y) (k : K) : ℝ := k.val l
  have hφ (l : Y) : Continuous (φ l) := (continuous_apply l).comp continuous_subtypeVal
  have hφ' (k : K) : Continuous fun l ↦ φ l k := by
    obtain ⟨_, x, rfl⟩ := k
    exact (continuous_apply x).comp (hi.continuous.comp continuous_subtypeVal)
  obtain ⟨E, hE, hsep⟩ := exists_countable hP φ hφ hφ' fun a b h ↦ Subtype.ext (funext h)
  have : Countable E := hE.to_subtype
  have : SecondCountableTopology K :=
    (Continuous.isClosedEmbedding (f := fun k (l : E) ↦ φ l.val k)
      (continuous_pi fun l ↦ hφ l.val) fun a b h ↦
        hsep a b fun l hl ↦ congrFun h ⟨l, hl⟩).secondCountableTopology
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis K
  have hK : CountableNetwork K := ⟨⟨b, hbc, fun _ _ ho hx ↦ hb.exists_subset_of_mem_open hx ho⟩⟩
  have hcp : CountableNetwork (CpSpace K) :=
    (CountableNetwork.invariant PointwiseFunctionSpace.homeomorphSubtype).mp
      (PointwiseFunctionSpace.countableNetwork hK inferInstance)
  have hiK : IsInducing (Subtype.val : CpSpace K → K → ℝ) := ⟨rfl⟩
  let j (l : Y) : CpSpace K := ⟨φ l, hφ l⟩
  have hj : Continuous j := hiK.continuous_iff.mpr (continuous_pi hφ')
  let r (g : CpSpace K) : X → ℝ := g.val ∘ q
  have hr : Continuous r := continuous_pi fun x ↦ (continuous_apply (q x)).comp hiK.continuous
  have hrj : IsInducing (r ∘ j) := hi.comp IsInducing.subtypeVal
  obtain ⟨N, hN, h⟩ := (CountableNetwork.of_isInducing (IsInducing.of_comp hj hr hrj)).out
  exact ⟨N, hN, fun U ho x hx ↦ h x U ho hx⟩

/-- TBE-OP-0845: under the proper forcing axiom, there is no separable compact Hausdorff space `X`
such that `C_p(X)` has a Lindelöf subspace without a countable network. -/
public theorem op0845 : SetTheory.PFA →
    ¬ TkachukCpOpenProblems.ZfcCompactSeparableCpLindelofUncountableNetWeight := by
  rintro hP ⟨X, _, Y, -, _, -, _, _, hn⟩
  exact hn (hasCountableNetwork hP Y)

end TopologyByExample.OpenProblems.Resolved.LindelofNetwork
