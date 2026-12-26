/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ReflectIdeal

/-!
# Every valid final ideal name admits a valid guess

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open TreeTrace IdealRead StationaryIdeal
namespace IdealCase
variable {J v s F Z : ZFSet.{u}} {K : Set ZFSet.{u}}

namespace Ready

variable {hd : δ ∈ aleph2In M.carrier} {E : Data (M.extend _ hg).carrier}
  {n : Numbers (M.extend _ hg).carrier} (d : Ready hg δ hd E n x)

/-- The restricted name is valid for every generic over the stage model. -/
theorem valid (hv : E.Valid) : d.earlier.Valid := by
  apply valid_of_larger d.earlier d.lift.sub E.souslin
  intro K hh
  have hh' : IsGeneric E.treePoset K := hh
  have hk : IsGeneric d.earlier.treePoset K :=
    restrict_generic d.lift.sub d.tree d.souslin hh
  have hl := d.lift.branch hk hh'
  have h : Tall ((M.extend _ hg).extend _ hh').carrier (E.domain K) (E.ideal K) := hv K hh'
  rw [d.toRestriction.same_domain]
  refine ⟨Lift.stationary_down hl.sub hl.one h.1,
    laws hl (d.earlier.ideal_mem hk) h.2.1 (d.membership hk hh' hv) (d.directed hk hh' hv),
    fun D hd hs hst ↦ ?_⟩
  obtain ⟨B, hb, hc, hbd, A, ha, hab, hi⟩ := segment hl h (E.ideal_mem hh') hd hs hst
  have hbs := fun i (hi : i ∈ B) ↦ hst.1 (hbd hi)
  rw [souslinTree_aleph1In_eq _ _ _ hk] at hbs
  obtain ⟨C, hc, hcb, hi⟩ := d.infinite hk hh' hb hc (fun _ h ↦ hbs _ h) ha hab hi
  exact ⟨C, hc, fun _ h ↦ hbd (hcb h), hi⟩

end Ready

/-- Apply diamond and reflection to one full ideal name. -/
theorem at_cut (c : Campaign hg T) (E : Data (M.extend _ hg).carrier) (he : E.T = T)
    (n : Numbers (M.extend _ hg).carrier) :
    ∃ δ, ∃ hd : δ ∈ aleph2In M.carrier, ∃ x, Ready hg δ hd E n x ∧
      ResponseAt hg T (tab (aleph2In M.carrier) (aleph1In M.carrier) T True (n.writes E))
        δ x hd := by
  have hm : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hb := tab_mem (mode := True) (hm aleph2In_mem) (hm aleph1In_mem) c.last (n.writes_def E)
  obtain ⟨δ, hd, ho, hcl, x, h⟩ := c.choose (n.closed c E he) hb tab_sub
  have hl := c.lift hd
  have hr : n.Reads E δ x := by
    unfold Numbers.Reads
    rw [c.one, c.two, he]
    exact ⟨isOrdinal_aleph2In.isTransitive _ hd,
      (isOrdinal_aleph2In.mem hd).isTransitive _ ho (omega_subset_aleph1In ZFSet.omega_zero),
      h.reads⟩
  refine ⟨_, hd, x, ⟨⟨hl, he.symm ▸ ground_subset hg hd c.tree, he.symm ▸ c.earlier hd,
    ground_subset hg hd (trans aleph2In_mem hd), h.mem, he.symm ▸ h.tag, hr,
    fun _ ha ↦ Numbers.before hcl hd ho c.one c.two hl ha⟩, ?_, c.two, hcl⟩, h⟩
  rw [← hl.one, c.one]
  exact (isOrdinal_aleph2In.mem hd).isTransitive _ ho

end IdealCase

end TopologyByExample.Forcing.TightIteration
