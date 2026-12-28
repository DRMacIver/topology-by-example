/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ReadIdeal

/-!
# Countably many local choices of upper bound

The upper bounds supplied by the ideal along different branches need
not initially agree. The Souslin property bounds the heights at
which witnesses have to be read.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel CohenSymmetry StationaryIdeal

namespace IdealRead

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B L U X Y S J R T D f g t s r i j k b a p Ω δ α β γ : ZFSet.{u}}

open TreeTrace CoherentTree SouslinPair

namespace Data

variable (D : Data V)
  {M : CTM.{u}} (E : Data M.carrier) {G : Set ZFSet.{u}} (hg : IsGeneric E.treePoset G)

/-- The pointwise upper bound test for a fixed family of inputs. -/
def Upper (L r B : ZFSet.{u}) := D.Accept r B ∧ ∀ A ∈ L, AlmostSub A B

/-- The test is definable. -/
theorem upper_def (hl : L ∈ V) : Definable2 V (D.Upper L) := by
  unfold Upper
  zfdef [D.accept_def, almost_def (V := V)]

/-- Directedness applies to every internal countable nonempty family. -/
theorem directed_family (h : IdealAt V ZFSet.omega S J) (hj : J ∈ V)
    (hl : L ∈ V) (hc : IsCountableIn V L) (hs : L ⊆ J) :
    ∃ B ∈ J, ∀ A ∈ L, AlmostSub A B := by
  rcases ZFSet.eq_empty_or_nonempty L with rfl | ⟨A, ha⟩
  · exact ⟨_, h.2.1 ∅ (empty_mem _) (ZFSet.empty_subset _)
      ((finite_iff V _).mpr isFiniteIn_empty), fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨f, hf, hfun, hsur⟩ := hasSurjectionIn_of_hasInjectionIn hl omega_mem ha hc
  have hfj : ZFSet.IsFunc ZFSet.omega J f := by
    refine ⟨fun x hx ↦ ?_, hfun.2⟩
    obtain ⟨n, hn, B, hb, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hx)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hs hb⟩
  obtain ⟨B, hb, h⟩ := h.2.2.2.2 f hf hfj
  refine ⟨B, hb, fun C hC ↦ ?_⟩
  obtain ⟨n, hn, hnc⟩ := hsur C hC
  exact (almost_iff (trans hl hC) (trans hj hb)).mp (h n hn C (hs hC) hnc)

/-- An extension of any given node accepts an upper bound. -/
theorem local_upper (h : E.Valid) (ht : t ∈ E.T) (hl : L ∈ M.carrier)
    (hc : IsCountableIn M.carrier L) (hs : L ⊆ pool M.carrier)
    (ha : ∀ A ∈ L, E.Accept t A) :
    ∃ r ∈ E.T, t ⊆ r ∧ ∃ B ∈ pool M.carrier, E.Upper L r B := by
  obtain ⟨G, hg, htg⟩ := exists_generic M E.treePoset ht
  have := (M.extend _ hg).model
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨f, hf, hi⟩ := hc
  obtain ⟨B, hb, hu⟩ := directed_family (h G hg).2.1 (E.ideal_mem hg)
    (hsub hl) ⟨f, hsub hf, hi⟩ (fun A hx ↦ (E.accepts_iff ht (hs hx)).mp (ha A hx) G hg htg)
  obtain ⟨hb, s, hsg, hy⟩ := mem_trace.mp hb
  obtain ⟨r, hr, hrt, hrs⟩ := hg.directed htg hsg
  have hle := @souslinTreePoset_le_iff _ _ E.T E.tree E.souslin
  exact ⟨r, hg.subset hr, (hle.mp hrt).2.2, B, hb, E.accept_mono (hle.mp hrs).2.2
    (E.accept_label (hg.subset hsg) hy), hu⟩

/-- At a common level every node above t accepts some upper bound. -/
theorem upper_level (h : E.Valid) (ht : t ∈ E.T) (hl : L ∈ M.carrier)
    (hc : IsCountableIn M.carrier L) (hs : L ⊆ pool M.carrier)
    (ha : ∀ A ∈ L, E.Accept t A) :
    ∃ α ∈ aleph1In M.carrier, dom t ⊆ α ∧
      ∀ r ∈ E.T, dom r = α → t ⊆ r → ∃ B ∈ pool M.carrier, E.Upper L r B := by
  have := M.model
  have htV := trans E.tree ht
  have hu : pool M.carrier ∈ M.carrier := pool_mem
  let P (r : ZFSet.{u}) := dom t ⊆ dom r ∧ (t ⊆ r → ∃ B ∈ pool M.carrier, E.Upper L r B)
  have hp : Definable1 M.carrier P := by unfold P; zfdef [E.upper_def hl]
  obtain ⟨β, hβ, hy⟩ := E.souslin.exists_level E.tree hp (by
    intro r _ s hs hrs hr
    refine ⟨fun _ h ↦ BranchLadder.dom_sub hrs (hr.1 h), fun hts ↦ ?_⟩
    obtain ⟨B, hb, hac, hcov⟩ := hr.2
      (TreePoset.subset_of_dom (TreePoset.tree_isFunction E.souslin hs) hts hrs hr.1)
    exact ⟨B, hb, E.accept_mono hrs hac, hcov⟩) (by
    intro x hx
    obtain ⟨r, hr, he, hxr⟩ := E.souslin.2.2.2.2.1 x hx _
      (union_mem_of_isOrdinal isOrdinal_aleph1In (E.souslin.isOrdinal_dom hx)
        (E.souslin.isOrdinal_dom ht)) (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
    have htr : dom t ⊆ dom r := by rw [he]; exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
    by_cases h : t ⊆ r
    · obtain ⟨w, hw, hrw, hw'⟩ := E.local_upper ‹E.Valid› hr hl hc hs
        (fun A hA ↦ E.accept_mono h (ha A hA))
      exact ⟨w, hw, fun _ h ↦ hrw (hxr h), fun _ h ↦ BranchLadder.dom_sub hrw (htr h),
        fun _ ↦ hw'⟩
    exact ⟨r, hr, hxr, htr, fun hn ↦ (h hn).elim⟩)
  refine ⟨_, union_mem_of_isOrdinal isOrdinal_aleph1In hβ (E.souslin.isOrdinal_dom ht),
    fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun r hr he ↦ (hy _ hr ?_).2⟩
  rw [he]
  exact fun _ h ↦ ZFSet.mem_union.mpr (.inl h)

end Data

end IdealRead

end TopologyByExample.Forcing.TreePromises
