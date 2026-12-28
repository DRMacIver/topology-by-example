/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Combinatorics.Hindman
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# A return-set lemma for shrinking group neighbourhoods

The ultrafilters containing every term of a shrinking sequence of
identity neighbourhoods form a compact subsemigroup of the ultrafilter
semigroup of the discrete group. Choose p in a minimal closed left
ideal. For any q in the subsemigroup, some r sends qp back to p.
Consequently, whenever W belongs to p, some left translate of WW⁻¹
belongs to q.

The left-ideal argument is the standard compact semigroup method.
We use Mathlib's multiplication from `Mathlib.Combinatorics.Hindman`
and adapt the Zorn argument in `Mathlib.Topology.Algebra.Semigroup`.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology
attribute [local instance] Ultrafilter.mul Ultrafilter.semigroup

namespace TopologyByExample.OpenProblems.Resolved.TightCosets

variable {G : Type} [Group G] [TopologicalSpace G]

/-- A decreasing sequence of identity neighbourhoods with room for products. -/
structure Tower (G : Type) [Group G] [TopologicalSpace G] where
  /-- Successive neighbourhoods of the identity. -/
  V : ℕ → Set G
  near : ∀ n, V n ∈ 𝓝 (1 : G)
  prod : ∀ n x, x ∈ V (n + 1) → ∀ y, y ∈ V (n + 1) → x * y ∈ V n

namespace Tower

variable (T : Tower G)

/-- Ultrafilters which contain every level of a tower. -/
def hull : Set (Ultrafilter G) := {p | ∀ n, T.V n ∈ p}

theorem mono : Antitone T.V := by
  apply antitone_nat_of_succ_le
  intro n x hx
  simpa using T.prod n x hx 1 (mem_of_mem_nhds (T.near _))

theorem one_mem : (pure (1 : G) : Ultrafilter G) ∈ T.hull :=
  fun n ↦ Ultrafilter.mem_pure.mpr (mem_of_mem_nhds (T.near n))

theorem closed : IsClosed T.hull := by
  simp only [hull, ofPred_forall]
  exact isClosed_iInter fun n ↦ ultrafilter_isClosed_basic _

theorem mul_mem {p q : Ultrafilter G} (hp : p ∈ T.hull) (hq : q ∈ T.hull) :
    p * q ∈ T.hull := by
  intro n
  change ∀ᶠ x in p, ∀ᶠ y in q, x * y ∈ T.V n
  filter_upwards [hp (n + 1)] with x hx
  filter_upwards [hq (n + 1)] with y hy
  exact T.prod n x hx y hy

/-- A test which holds throughout the hull holds already at a finite level. -/
theorem level {U W : Set G} (h : ∀ p ∈ T.hull, U ∈ p → W ∈ p) :
    ∃ n, T.V n ∩ U ⊆ W := by
  let K := {p : Ultrafilter G | U ∈ p} ∩ {p : Ultrafilter G | W ∈ p}ᶜ
  have hk : IsCompact K := ((ultrafilter_isClosed_basic U).inter
    (ultrafilter_isOpen_basic W).isClosed_compl).isCompact
  let L (n : ℕ) := {p : Ultrafilter G | T.V n ∈ p}
  have hdis : Disjoint K (⋂ n, L n) := by
    rw [disjoint_left]
    exact fun p hp hp' ↦ hp.2 (h p (mem_iInter.mp hp') hp.1)
  have hmono : Antitone L :=
    fun i j hij p hp ↦ Filter.mem_of_superset hp (T.mono hij)
  obtain ⟨n, hn⟩ := hk.elim_directed_family_closed L
    (fun n ↦ ultrafilter_isClosed_basic _) hdis
    (fun i j ↦ ⟨max i j, hmono (le_max_left _ _), hmono (le_max_right _ _)⟩)
  refine ⟨n, fun x hx ↦ ?_⟩
  by_contra he
  have hkx : (pure x : Ultrafilter G) ∈ K :=
    ⟨Ultrafilter.mem_pure.mpr hx.2, fun h ↦ he (Ultrafilter.mem_pure.mp h)⟩
  exact disjoint_left.mp hn hkx (Ultrafilter.mem_pure.mpr hx.1)

/-- Choose a tower refining a given sequence of neighbourhoods. -/
theorem refining [ContinuousMul G] (N : ℕ → Set G) (hN : ∀ n, N n ∈ 𝓝 (1 : G)) :
    ∃ T : Tower G, ∀ n, T.V n ⊆ N n := by
  let D := {U : Set G // U ∈ 𝓝 (1 : G)}
  have step (n : ℕ) (U : D) : ∃ W : D, W.val ⊆ N (n + 1) ∧
      ∀ x ∈ W.val, ∀ y ∈ W.val, x * y ∈ U.val := by
    obtain ⟨V, hv, hv1, h⟩ := exists_open_nhds_one_split U.property
    exact ⟨⟨V ∩ N (n + 1), inter_mem (hv.mem_nhds hv1) (hN _)⟩, inter_subset_right,
      fun x hx y hy ↦ h _ hx.1 _ hy.1⟩
  choose shrink hn hmul using step
  let v : ℕ → D := fun n ↦ Nat.rec ⟨N 0, hN 0⟩ shrink n
  refine ⟨⟨fun n ↦ (v n).val, fun n ↦ (v n).property, fun n ↦ hmul n (v n)⟩, ?_⟩
  rintro (_ | n)
  · exact subset_rfl
  exact hn n (v n)

private theorem minimal :
    ∃ p ∈ T.hull, ∀ q ∈ T.hull, ∃ r ∈ T.hull, r * (q * p) = p := by
  let P := {L : Set (Ultrafilter G) | IsClosed L ∧ L.Nonempty ∧ L ⊆ T.hull ∧
    ∀ q ∈ T.hull, ∀ p ∈ L, q * p ∈ L}
  have hT : T.hull ∈ P :=
    ⟨T.closed, ⟨_, T.one_mem⟩, subset_rfl, fun _ hq _ hp ↦ T.mul_mem hq hp⟩
  have chain (c : Set (Set (Ultrafilter G))) (hc : c ⊆ P)
      (hd : IsChain (· ⊆ ·) c) (hne : c.Nonempty) : ∃ L ∈ P, ∀ A ∈ c, L ⊆ A := by
    have : Nonempty c := hne.to_subtype
    have hds : IsChain (· ⊇ ·) c := hd.symm
    let L := ⋂ B : c, B.val
    have hsub (B : c) : L ⊆ B.val := iInter_subset (fun A : c ↦ A.val) B
    obtain ⟨B, hB⟩ := hne
    refine ⟨L, ⟨isClosed_iInter (fun B ↦ (hc B.property).1), ?_,
      (hsub ⟨B, hB⟩).trans (hc hB).2.2.1, ?_⟩, fun A hA ↦ hsub ⟨A, hA⟩⟩
    · exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (fun A : c ↦ A.val) hds.directedOn.directed_val
        (fun A ↦ (hc A.property).2.1) (fun A ↦ (hc A.property).1.isCompact)
        (fun A ↦ (hc A.property).1)
    intro q hq p hp
    exact mem_iInter.mpr fun A ↦ (hc A.property).2.2.2 q hq p (hsub A hp)
  obtain ⟨L, hL, hm⟩ := zorn_superset_nonempty P chain T.hull hT
  obtain ⟨p, hp⟩ := hm.prop.2.1
  refine ⟨p, hL hp, fun q hq ↦ ?_⟩
  have hqp := hm.prop.2.2.2 q hq p hp
  let f (r : Ultrafilter G) := r * (q * p)
  have hsub : f '' T.hull ⊆ L := by
    rintro _ ⟨r, hr, rfl⟩
    exact hm.prop.2.2.2 r hr _ hqp
  have he : f '' T.hull = L := by
    apply hm.eq_of_subset _ hsub
    refine ⟨(T.closed.isCompact.image (Ultrafilter.continuous_mul_left _)).isClosed,
      ⟨_, mem_image_of_mem f T.one_mem⟩, hsub.trans hL, ?_⟩
    rintro r hr _ ⟨s, hs, rfl⟩
    exact ⟨r * s, T.mul_mem hr hs, mul_assoc _ _ _⟩
  exact he.ge hp

/-- An ultrafilter p whose return sets cover the tower by left translations. -/
theorem returns : ∃ p ∈ T.hull, ∀ W ∈ p, ∀ q ∈ T.hull, ∃ g : G,
    ∀ᶠ x in q, ∃ u ∈ W, ∃ v ∈ W, g * x = u * v⁻¹ := by
  obtain ⟨p, hp, hm⟩ := T.minimal
  refine ⟨p, hp, fun W hw q hq ↦ ?_⟩
  obtain ⟨r, -, hr⟩ := hm q hq
  have h : ∀ᶠ g in r, ∀ᶠ x in q, ∀ᶠ y in p, g * (x * y) ∈ W := by
    change W ∈ r * (q * p)
    rwa [hr]
  obtain ⟨g, hg⟩ := h.exists
  refine ⟨g, ?_⟩
  filter_upwards [hg] with x hx
  obtain ⟨y, hy, hy'⟩ := (hx.and (show ∀ᶠ y in p, y ∈ W from hw)).exists
  exact ⟨_, hy, _, hy', by rw [← mul_assoc g, mul_inv_cancel_right]⟩

end Tower

end TopologyByExample.OpenProblems.Resolved.TightCosets
