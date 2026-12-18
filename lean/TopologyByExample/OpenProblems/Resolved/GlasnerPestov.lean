/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.TopologicalGroups
import Mathlib.Topology.Algebra.Group.Quotient

/-!
# A free compact action from a compact action without a global fixed point

For an abelian group acting on a minimal compact space, each element either fixes
every point or fixes none. Quotienting by a point stabilizer thus produces a free
action. If there was no global fixed point, the quotient is nontrivial.
Every continuous character of this quotient pulls back to a continuous character
of the original group. This identifies Pestov's existence question (TBE-OP-0482)
with the negation of Glasner's fixed-point question (TBE-OP-0078).

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.GlasnerPestov

open Set Topology ArhangelskiiTkachenkoGroups2

variable {G X : Type} [CommGroup G] [TopologicalSpace G]
  [TopologicalSpace X] [Nonempty X] [CompactSpace X] [T2Space X]

/-- Restrict to a minimal compact subspace. Commutativity makes the fixed set of
each group element invariant, so all point stabilizers there coincide. -/
private theorem common_stabilizer (act : G → X → X) (ha : IsGAction act) :
    ∃ S : Set X, S.Nonempty ∧ IsClosed S ∧
      (∀ g x, x ∈ S → act g x ∈ S) ∧
      ∀ g x, x ∈ S → act g x = x → ∀ y ∈ S, act g y = y := by
  let family := {S : Set X | S.Nonempty ∧ IsClosed S ∧ ∀ g x, x ∈ S → act g x ∈ S}
  have hchain : ∀ c ⊆ family, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ s ∈ family, ∀ t ∈ c, s ⊆ t := by
    intro c hc hdir hne
    have : Nonempty c := hne.to_subtype
    refine ⟨⋂₀ c, ⟨?_, isClosed_sInter (fun _ ht => (hc ht).2.1), ?_⟩,
      fun _ ht => sInter_subset_of_mem ht⟩
    · exact IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
        (show IsChain (· ⊇ ·) c from hdir.symm).directedOn (fun _ ht => (hc ht).1)
        (fun _ ht => (hc ht).2.1.isCompact) (fun _ ht => (hc ht).2.1)
    · intro g x hx
      exact mem_sInter.mpr (fun t ht => (hc ht).2.2 g x (mem_sInter.mp hx t ht))
  obtain ⟨S, -, hS⟩ := zorn_superset_nonempty family hchain univ
    ⟨univ_nonempty, isClosed_univ, fun _ _ _ => mem_univ _⟩
  obtain ⟨hne, hc, hi⟩ := hS.prop
  refine ⟨S, hne, hc, hi, ?_⟩
  intro g x hx hg y hy
  have hcont : Continuous (act g) :=
    ha.1.comp ((continuous_const (y := g)).prodMk continuous_id)
  have hfix : S ∩ {z | act g z = z} ∈ family := by
    refine ⟨⟨x, hx, hg⟩, hc.inter (isClosed_eq hcont continuous_id), ?_⟩
    rintro a z ⟨hz, he⟩
    refine ⟨hi a z hz, ?_⟩
    change act g z = z at he
    change act g (act a z) = act a z
    rw [← ha.2.2, mul_comm g a, ha.2.2, he]
  exact (hS.2 hfix inter_subset_left hy).2

/-- An action without a common fixed point gives a free action of a nontrivial
Hausdorff quotient, still with no nontrivial continuous characters. -/
private theorem free_quotient [IsTopologicalGroup G]
    (hχ : ∀ χ : G →* Circle, Continuous χ → ∀ g, χ g = 1)
    (act : G → X → X) (ha : IsGAction act)
    (hno : ¬ ∃ x, ∀ g, act g x = x) :
    TopologicalGroups.PestovAbelianMinimallyAlmostPeriodicFreeCompactAction := by
  obtain ⟨S, hne, hc, hi, hfix⟩ := common_stabilizer act ha
  obtain ⟨x, hx⟩ := hne
  let K : Subgroup G :=
    { carrier := {g | act g x = x}
      one_mem' := ha.2.1 x
      mul_mem' := by
        intro g h hg hh
        change act g x = x at hg
        change act h x = x at hh
        change act (g * h) x = x
        rw [ha.2.2, hh, hg]
      inv_mem' := by
        intro g hg
        change act g x = x at hg
        change act g⁻¹ x = x
        calc
          act g⁻¹ x = act g⁻¹ (act g x) := congrArg (act g⁻¹) hg.symm
          _ = x := by rw [← ha.2.2, inv_mul_cancel, ha.2.1] }
  have hcont : Continuous (fun g => act g x) :=
    ha.1.comp (continuous_id.prodMk (continuous_const (y := x)))
  have : IsClosed (K : Set G) := isClosed_eq hcont (continuous_const (y := x))
  have hnt : Nontrivial (G ⧸ K) := by
    by_contra hs
    have : Subsingleton (G ⧸ K) := not_nontrivial_iff_subsingleton.mp hs
    exact hno ⟨x, fun g => (QuotientGroup.eq_one_iff (N := K) g).mp
      (Subsingleton.elim _ _)⟩
  let ρ (q : G ⧸ K) (y : S) : S :=
    Quotient.liftOn' q (fun g => (⟨act g y, hi g y y.property⟩ : S)) (by
      intro a b hab
      have he : act (a⁻¹ * b) x = x := QuotientGroup.leftRel_apply.mp hab
      apply Subtype.ext
      change act a y = act b y
      calc
        act a y = act a (act (a⁻¹ * b) y) :=
          congrArg (act a) (hfix _ x hx he y y.property).symm
        _ = act b y := by rw [← ha.2.2, mul_inv_cancel_left])
  refine ⟨G ⧸ K, inferInstance, inferInstance, inferInstance, inferInstance, hnt, ?_,
    S, inferInstance, isCompact_iff_compactSpace.mp hc.isCompact, inferInstance,
    ⟨⟨x, hx⟩⟩, ρ, ?_, ?_, ?_, ?_⟩
  · intro χ hχc q
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
    exact hχ (χ.comp (QuotientGroup.mk' K)) (hχc.comp QuotientGroup.continuous_mk) g
  · have hq : IsOpenQuotientMap (Prod.map (QuotientGroup.mk : G → G ⧸ K) (id : S → S)) :=
      QuotientGroup.isOpenQuotientMap_mk.prodMap IsOpenQuotientMap.id
    rw [← hq.continuous_comp_iff]
    have h : Continuous (fun p : G × S => act p.1 p.2.val) :=
      ha.1.comp (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))
    exact h.subtype_mk (fun p => hi p.1 p.2 p.2.property)
  · exact fun y => Subtype.ext (ha.2.1 y)
  · intro a b y
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective a
    obtain ⟨h, rfl⟩ := QuotientGroup.mk_surjective b
    exact Subtype.ext (ha.2.2 g h y)
  · intro q y hy
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
    exact (QuotientGroup.eq_one_iff g).mpr
      (hfix g y y.property (congrArg Subtype.val hy) x hx)

/-- Pestov's free action exists exactly when Glasner's fixed-point assertion fails. -/
public theorem op0482 :
    TopologicalGroups.PestovAbelianMinimallyAlmostPeriodicFreeCompactAction ↔
      ¬ GlasnerMinimallyAlmostPeriodicAbelianFixedPoint := by
  constructor
  · rintro ⟨G, _, _, ht, h₂, hn, hχ, X, _, hc, hX, hne, act, ha, he, hm, hf⟩ h
    obtain ⟨x, hx⟩ := h G ht h₂ hχ X act hne hc hX ⟨ha, he, hm⟩
    obtain ⟨g, hg⟩ := exists_ne (1 : G)
    exact hg (hf g x (hx g))
  · intro h
    by_contra hn
    apply h
    intro G _ _ ht _ hχ X _ act hne hc h₂ ha
    by_contra hno
    exact hn (free_quotient hχ act ha hno)

end TopologyByExample.OpenProblems.Solutions.GlasnerPestov
