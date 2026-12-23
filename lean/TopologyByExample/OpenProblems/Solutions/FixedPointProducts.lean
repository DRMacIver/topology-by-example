/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.FixedPointProducts
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# Solution wrapper for `FixedPointProducts`

The fixed-point product constructions and homotopy-obstruction theorems live in
`TopologyByExample.Theorems.FixedPointProducts`.

The retraction proofs adapt arguments by Gemini and Claude under the direction of
David R. MacIver. Codex (OpenAI GPT-6) wrote this file under the direction of
Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.FixedPointProducts

open TopologyByExample.FixedPointProducts FrontierMined

private abbrev S := sierpinskiProduct
private abbrev B := betaNatProduct

private theorem ha : ¬AsphericalSpace RealProjectivePlane :=
  CWManifolds.realProjectivePlane_not_aspherical

private theorem ht : ¬TorsionFreeFundamentalGroupSpace RealProjectivePlane :=
  CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup

/-- TBE-OP-7800. Fixed-point property, not metrizable, fundamental group with torsion. -/
theorem op7800 : Curated100Frontier7800 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.regular inferInstance, h.torsion⟩

/-- TBE-OP-7801. Fixed-point property, not aspherical, not metrizable. -/
theorem op7801 : Curated100Frontier7801 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.regular inferInstance⟩

/-- TBE-OP-7924. Fixed-point property, not aspherical, not Corson compact. -/
theorem op7924 : Curated100Frontier7924 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hc ↦ h.compact hc.out.1⟩

/-- TBE-OP-7925. Fixed-point property, not Corson compact, fundamental group with torsion. -/
theorem op7925 : Curated100Frontier7925 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hc ↦ h.compact hc.out.1, h.torsion⟩

/-- TBE-OP-7929. Fixed-point property, not aspherical, not completely metrizable. -/
theorem op7929 : Curated100Frontier7929 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.regular inferInstance⟩

/-- TBE-OP-7931. Fixed-point property, not completely metrizable, fundamental group with
torsion. -/
theorem op7931 : Curated100Frontier7931 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.regular inferInstance, h.torsion⟩

/-- TBE-OP-7991. Fixed-point property, not perfectly normal, fundamental group with torsion. -/
theorem op7991 : Curated100Frontier7991 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.normal inferInstance, h.torsion⟩

/-- TBE-OP-7994. Fixed-point property, not aspherical, not perfectly normal. -/
theorem op7994 : Curated100Frontier7994 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.normal inferInstance⟩

/-- TBE-OP-8016. Fixed-point property, not KC, fundamental group with torsion. -/
theorem op8016 : Curated100Frontier8016 := by
  exact ⟨S, inferInstance, sierpinski_fixed, sierpinski_not_kc, not_torsionFree_prod ht⟩

/-- TBE-OP-8020. Fixed-point property, not aspherical, not KC. -/
theorem op8020 : Curated100Frontier8020 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, sierpinski_not_kc⟩

/-- TBE-OP-8028. Fixed-point property, not KC square, fundamental group with torsion. -/
theorem op8028 : Curated100Frontier8028 := by
  exact ⟨S, inferInstance, sierpinski_fixed, sierpinski_not_square, not_torsionFree_prod ht⟩

/-- TBE-OP-8031. Fixed-point property, not aspherical, not KC square. -/
theorem op8031 : Curated100Frontier8031 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, sierpinski_not_square⟩

/-- TBE-OP-8037. Fixed-point property, not Hausdorff, fundamental group with torsion. -/
theorem op8037 : Curated100Frontier8037 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    fun _ ↦ sierpinski_not_t1 inferInstance, not_torsionFree_prod ht⟩

/-- TBE-OP-8040. Fixed-point property, not aspherical, not Hausdorff. -/
theorem op8040 : Curated100Frontier8040 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_aspherical_prod ha, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8041. Fixed-point property, not aspherical, not completely regular. -/
theorem op8041 : Curated100Frontier8041 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.regular inferInstance⟩

/-- TBE-OP-8045. Fixed-point property, not completely regular, fundamental group with torsion.
-/
theorem op8045 : Curated100Frontier8045 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.regular inferInstance, h.torsion⟩

/-- TBE-OP-8054. Fixed-point property, fundamental group with torsion, not Urysohn. -/
theorem op8054 : Curated100Frontier8054 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_torsionFree_prod ht, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8058. Fixed-point property, not aspherical, not Urysohn. -/
theorem op8058 : Curated100Frontier8058 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_aspherical_prod ha, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8091. Fixed-point property, not aspherical, not dyadic. -/
theorem op8091 : Curated100Frontier8091 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hc ↦ h.compact hc.out.1⟩

/-- TBE-OP-8092. Fixed-point property, not dyadic, fundamental group with torsion. -/
theorem op8092 : Curated100Frontier8092 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hc ↦ h.compact hc.out.1, h.torsion⟩

/-- TBE-OP-8117. Fixed-point property, not aspherical, not CW-complex. -/
theorem op8117 : Curated100Frontier8117 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.localConn CWComplexes.cw_locallyConnected⟩

/-- TBE-OP-8121. Fixed-point property, not CW-complex, fundamental group with torsion. -/
theorem op8121 : Curated100Frontier8121 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.localConn CWComplexes.cw_locallyConnected, h.torsion⟩

/-- TBE-OP-8150. Fixed-point property, not fully normal, fundamental group with torsion. -/
theorem op8150 : Curated100Frontier8150 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hf ↦ h.normal hf.1.normalSpace, h.torsion⟩

/-- TBE-OP-8151. Fixed-point property, not aspherical, not fully normal. -/
theorem op8151 : Curated100Frontier8151 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hf ↦ h.normal hf.1.normalSpace⟩

/-- TBE-OP-8246. Fixed-point property, not regular, fundamental group with torsion. -/
theorem op8246 : Curated100Frontier8246 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.regular, h.torsion⟩

/-- TBE-OP-8249. Fixed-point property, not aspherical, not regular. -/
theorem op8249 : Curated100Frontier8249 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.regular⟩

/-- TBE-OP-8255. Fixed-point property, not functionally Hausdorff, fundamental group with
torsion. -/
theorem op8255 : Curated100Frontier8255 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    fun _ ↦ sierpinski_not_t1 inferInstance, not_torsionFree_prod ht⟩

/-- TBE-OP-8258. Fixed-point property, not aspherical, not functionally Hausdorff. -/
theorem op8258 : Curated100Frontier8258 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_aspherical_prod ha, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8359. Fixed-point property, not T₁, fundamental group with torsion. -/
theorem op8359 : Curated100Frontier8359 := by
  exact ⟨S, inferInstance, sierpinski_fixed, sierpinski_not_t1, not_torsionFree_prod ht⟩

/-- TBE-OP-8363. Fixed-point property, not aspherical, not T₁. -/
theorem op8363 : Curated100Frontier8363 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, sierpinski_not_t1⟩

/-- TBE-OP-8370. Fixed-point property, fundamental group with torsion, nonunique sequential
limits. -/
theorem op8370 : Curated100Frontier8370 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_torsionFree_prod ht, sierpinski_not_unique⟩

/-- TBE-OP-8372. Fixed-point property, not aspherical, nonunique sequential limits. -/
theorem op8372 : Curated100Frontier8372 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, sierpinski_not_unique⟩

/-- TBE-OP-8574. Fixed-point property, not submetrizable, fundamental group with torsion. -/
theorem op8574 : Curated100Frontier8574 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    fun _ ↦ sierpinski_not_t1 inferInstance, not_torsionFree_prod ht⟩

/-- TBE-OP-8578. Fixed-point property, not aspherical, not submetrizable. -/
theorem op8578 : Curated100Frontier8578 := by
  exact ⟨S, inferInstance, sierpinski_fixed,
    not_aspherical_prod ha, fun _ ↦ sierpinski_not_t1 inferInstance⟩

/-- TBE-OP-8579. Fixed-point property, not aspherical, not compact. -/
theorem op8579 : Curated100Frontier8579 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.compact⟩

/-- TBE-OP-8583. Fixed-point property, not compact, fundamental group with torsion. -/
theorem op8583 : Curated100Frontier8583 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.compact, h.torsion⟩

/-- TBE-OP-8701. Contains a copy of $\beta\mathbb{N}$, fixed-point property, fundamental group
with torsion. -/
theorem op8701 : Curated100Frontier8701 := by
  exact ⟨B, inferInstance, beta_contains, beta_fixed, not_torsionFree_prod ht⟩

/-- TBE-OP-8704. Contains a copy of $\beta\mathbb{N}$, fixed-point property, not aspherical. -/
theorem op8704 : Curated100Frontier8704 := by
  exact ⟨B, inferInstance, beta_contains, beta_fixed, not_aspherical_prod ha⟩

/-- TBE-OP-8752. Fixed-point property, not aspherical, not countably paracompact. -/
theorem op8752 : Curated100Frontier8752 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-8756. Fixed-point property, not countably paracompact, fundamental group with
torsion. -/
theorem op8756 : Curated100Frontier8756 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.torsion⟩

/-- TBE-OP-8857. Fixed-point property, not paracompact, fundamental group with torsion. -/
theorem op8857 : Curated100Frontier8857 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.torsion⟩

/-- TBE-OP-8861. Fixed-point property, not aspherical, not paracompact. -/
theorem op8861 : Curated100Frontier8861 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-8979. Fixed-point property, not aspherical, not countably metacompact. -/
theorem op8979 : Curated100Frontier8979 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.countMeta⟩

/-- TBE-OP-8988. Fixed-point property, not countably metacompact, fundamental group with
torsion. -/
theorem op8988 : Curated100Frontier8988 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.countMeta, h.torsion⟩

/-- TBE-OP-8999. Fixed-point property, not realcompact, fundamental group with torsion. -/
theorem op8999 : Curated100Frontier8999 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.regular inferInstance, h.torsion⟩

/-- TBE-OP-9000. Fixed-point property, not second countable, fundamental group with torsion. -/
theorem op9000 : Curated100Frontier9000 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.not_first inferInstance, h.torsion⟩

/-- TBE-OP-9004. Fixed-point property, not aspherical, not realcompact. -/
theorem op9004 : Curated100Frontier9004 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.regular inferInstance⟩

/-- TBE-OP-9005. Fixed-point property, not aspherical, not second countable. -/
theorem op9005 : Curated100Frontier9005 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.not_first inferInstance⟩

/-- TBE-OP-9033. Fixed-point property, not metacompact, fundamental group with torsion. -/
theorem op9033 : Curated100Frontier9033 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.countMeta inferInstance, h.torsion⟩

/-- TBE-OP-9037. Fixed-point property, not aspherical, not metacompact. -/
theorem op9037 : Curated100Frontier9037 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-9038. Fixed-point property, not aspherical, uncountable tightness. -/
theorem op9038 : Curated100Frontier9038 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.tight⟩

/-- TBE-OP-9041. Fixed-point property, uncountable tightness, fundamental group with torsion.
-/
theorem op9041 : Curated100Frontier9041 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.tight, h.torsion⟩

/-- TBE-OP-9102. Fixed-point property, not sequential, fundamental group with torsion. -/
theorem op9102 : Curated100Frontier9102 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.sequential, h.torsion⟩

/-- TBE-OP-9105. Fixed-point property, not aspherical, not sequential. -/
theorem op9105 : Curated100Frontier9105 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.sequential⟩

/-- TBE-OP-9151. Fixed-point property, not Fréchet–Urysohn, fundamental group with torsion. -/
theorem op9151 : Curated100Frontier9151 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_frechet, h.torsion⟩

/-- TBE-OP-9158. Fixed-point property, not aspherical, not Fréchet–Urysohn. -/
theorem op9158 : Curated100Frontier9158 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_frechet⟩

/-- TBE-OP-9331. Fixed-point property, no σ-locally finite base, fundamental group with
torsion. -/
theorem op9331 : Curated100Frontier9331 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.not_first inferInstance, h.torsion⟩

/-- TBE-OP-9342. Fixed-point property, not aspherical, no σ-locally finite base. -/
theorem op9342 : Curated100Frontier9342 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.not_first inferInstance⟩

/-- TBE-OP-9399. Fixed-point property, not fully T₄, fundamental group with torsion. -/
theorem op9399 : Curated100Frontier9399 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.normal inferInstance, h.torsion⟩

/-- TBE-OP-9432. Fixed-point property, not aspherical, not fully T₄. -/
theorem op9432 : Curated100Frontier9432 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.normal inferInstance⟩

/-- TBE-OP-9433. Fixed-point property, not aspherical, not first countable. -/
theorem op9433 : Curated100Frontier9433 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_first⟩

/-- TBE-OP-9452. Fixed-point property, not first countable, fundamental group with torsion. -/
theorem op9452 : Curated100Frontier9452 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_first, h.torsion⟩

/-- TBE-OP-9490. Fixed-point property, not semiregular, fundamental group with torsion. -/
theorem op9490 : Curated100Frontier9490 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.semi, h.torsion⟩

/-- TBE-OP-9495. Fixed-point property, not aspherical, not semiregular. -/
theorem op9495 : Curated100Frontier9495 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.semi⟩

/-- TBE-OP-9560. Fixed-point property, not radial, fundamental group with torsion. -/
theorem op9560 : Curated100Frontier9560 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.radial, h.torsion⟩

/-- TBE-OP-9574. Fixed-point property, not aspherical, not radial. -/
theorem op9574 : Curated100Frontier9574 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.radial⟩

/-- TBE-OP-9646. Fixed-point property, not hereditarily paracompact, fundamental group with
torsion. -/
theorem op9646 : Curated100Frontier9646 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_hereditarilyParacompact, h.torsion⟩

/-- TBE-OP-9657. Fixed-point property, not aspherical, not hereditarily paracompact. -/
theorem op9657 : Curated100Frontier9657 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_hereditarilyParacompact⟩

/-- TBE-OP-9702. Fixed-point property, not aspherical, not countably compact. -/
theorem op9702 : Curated100Frontier9702 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_countablyCompact⟩

/-- TBE-OP-9720. Fixed-point property, not countably compact, fundamental group with torsion.
-/
theorem op9720 : Curated100Frontier9720 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_countablyCompact, h.torsion⟩

/-- TBE-OP-9795. Fixed-point property, not Lindelöf, fundamental group with torsion. -/
theorem op9795 : Curated100Frontier9795 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.lindelof, h.torsion⟩

/-- TBE-OP-9796. Fixed-point property, not normal, fundamental group with torsion. -/
theorem op9796 : Curated100Frontier9796 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.normal, h.torsion⟩

/-- TBE-OP-9806. Fixed-point property, not aspherical, not Lindelöf. -/
theorem op9806 : Curated100Frontier9806 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.lindelof⟩

/-- TBE-OP-9807. Fixed-point property, not aspherical, not normal. -/
theorem op9807 : Curated100Frontier9807 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.normal⟩

/-- TBE-OP-9913. Fixed-point property, not aspherical, not completely normal. -/
theorem op9913 : Curated100Frontier9913 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.normal inferInstance⟩

/-- TBE-OP-9917. Fixed-point property, not completely normal, fundamental group with torsion.
-/
theorem op9917 : Curated100Frontier9917 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.normal inferInstance, h.torsion⟩

/-- TBE-OP-9978. Fixed-point property, fundamental group with torsion, not weakly locally
compact. -/
theorem op9978 : Curated100Frontier9978 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.torsion, h.weak⟩

/-- TBE-OP-9987. Fixed-point property, not aspherical, not weakly locally compact. -/
theorem op9987 : Curated100Frontier9987 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.weak⟩

/-- TBE-OP-10022. Fixed-point property, not hereditarily separable, fundamental group with
torsion. -/
theorem op10022 : Curated100Frontier10022 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_hereditarilySeparable, h.torsion⟩

/-- TBE-OP-10024. Fixed-point property, not σ-compact, fundamental group with torsion. -/
theorem op10024 : Curated100Frontier10024 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.lindelof inferInstance, h.torsion⟩

/-- TBE-OP-10036. Fixed-point property, not aspherical, not hereditarily separable. -/
theorem op10036 : Curated100Frontier10036 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_hereditarilySeparable⟩

/-- TBE-OP-10037. Fixed-point property, not aspherical, not σ-compact. -/
theorem op10037 : Curated100Frontier10037 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.lindelof inferInstance⟩

/-- TBE-OP-10089. Fixed-point property, not σ-locally compact, fundamental group with torsion.
-/
theorem op10089 : Curated100Frontier10089 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hc ↦ h.weak hc.2, h.torsion⟩

/-- TBE-OP-10117. Fixed-point property, not aspherical, not σ-locally compact. -/
theorem op10117 : Curated100Frontier10117 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hc ↦ h.weak hc.2⟩

/-- TBE-OP-10220. Fixed-point property, not limit point compact, fundamental group with
torsion. -/
theorem op10220 : Curated100Frontier10220 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_limitPointCompact, h.torsion⟩

/-- TBE-OP-10225. Fixed-point property, not sequentially compact, fundamental group with
torsion. -/
theorem op10225 : Curated100Frontier10225 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.not_countablyCompact inferInstance, h.torsion⟩

/-- TBE-OP-10231. Fixed-point property, not aspherical, not limit point compact. -/
theorem op10231 : Curated100Frontier10231 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_limitPointCompact⟩

/-- TBE-OP-10233. Fixed-point property, not aspherical, not sequentially compact. -/
theorem op10233 : Curated100Frontier10233 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.not_countablyCompact inferInstance⟩

/-- TBE-OP-10234. Fixed-point property, not aspherical, uncountably many disjoint nonempty
opens. -/
theorem op10234 : Curated100Frontier10234 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.ccc⟩

/-- TBE-OP-10247. Fixed-point property, uncountably many disjoint nonempty opens, fundamental
group with torsion. -/
theorem op10247 : Curated100Frontier10247 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.ccc, h.torsion⟩

/-- TBE-OP-10317. Fixed-point property, not hereditarily Lindelöf, fundamental group with
torsion. -/
theorem op10317 : Curated100Frontier10317 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.lindelof inferInstance, h.torsion⟩

/-- TBE-OP-10318. Fixed-point property, not locally arc connected, fundamental group with
torsion. -/
theorem op10318 : Curated100Frontier10318 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.localConn inferInstance, h.torsion⟩

/-- TBE-OP-10319. Fixed-point property, not locally relatively compact, fundamental group with
torsion. -/
theorem op10319 : Curated100Frontier10319 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.weak inferInstance, h.torsion⟩

/-- TBE-OP-10349. Fixed-point property, not aspherical, not hereditarily Lindelöf. -/
theorem op10349 : Curated100Frontier10349 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.lindelof inferInstance⟩

/-- TBE-OP-10350. Fixed-point property, not aspherical, not locally arc connected. -/
theorem op10350 : Curated100Frontier10350 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.localConn inferInstance⟩

/-- TBE-OP-10351. Fixed-point property, not aspherical, not locally relatively compact. -/
theorem op10351 : Curated100Frontier10351 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.weak inferInstance⟩

/-- TBE-OP-10352. Fixed-point property, not aspherical, not Baire. -/
theorem op10352 : Curated100Frontier10352 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_baire⟩

/-- TBE-OP-10356. Fixed-point property, not Baire, fundamental group with torsion. -/
theorem op10356 : Curated100Frontier10356 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_baire, h.torsion⟩

/-- TBE-OP-10439. Fixed-point property, not path connected, fundamental group with torsion. -/
theorem op10439 : Curated100Frontier10439 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.path, h.torsion⟩

/-- TBE-OP-10440. Fixed-point property, meagre, fundamental group with torsion. -/
theorem op10440 : Curated100Frontier10440 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun hn ↦ hn h.meagre, h.torsion⟩

/-- TBE-OP-10449. Fixed-point property, not aspherical, not path connected. -/
theorem op10449 : Curated100Frontier10449 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.path⟩

/-- TBE-OP-10450. Fixed-point property, not aspherical, meagre. -/
theorem op10450 : Curated100Frontier10450 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-10482. Fixed-point property, not locally compact, fundamental group with torsion. -/
theorem op10482 : Curated100Frontier10482 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.weak inferInstance, h.torsion⟩

/-- TBE-OP-10483. Fixed-point property, not locally path connected, fundamental group with
torsion. -/
theorem op10483 : Curated100Frontier10483 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.localConn inferInstance, h.torsion⟩

/-- TBE-OP-10491. Fixed-point property, not aspherical, not locally compact. -/
theorem op10491 : Curated100Frontier10491 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.weak inferInstance⟩

/-- TBE-OP-10492. Fixed-point property, not aspherical, not locally path connected. -/
theorem op10492 : Curated100Frontier10492 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, fun _ ↦ h.localConn inferInstance⟩

/-- TBE-OP-10590. Fixed-point property, not locally connected, fundamental group with torsion.
-/
theorem op10590 : Curated100Frontier10590 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.localConn, h.torsion⟩

/-- TBE-OP-10611. Fixed-point property, not aspherical, not locally connected. -/
theorem op10611 : Curated100Frontier10611 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.localConn⟩

/-- TBE-OP-10612. Fixed-point property, not aspherical, cardinality above $2^{\mathfrak{c}}$.
-/
theorem op10612 : Curated100Frontier10612 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, large⟩

/-- TBE-OP-10613. Fixed-point property, not aspherical, not core-compact. -/
theorem op10613 : Curated100Frontier10613 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_coreCompact⟩

/-- TBE-OP-10621. Fixed-point property, cardinality above $2^{\mathfrak{c}}$, fundamental group
with torsion. -/
theorem op10621 : Curated100Frontier10621 := by
  exact ⟨S, inferInstance, sierpinski_fixed, large, not_torsionFree_prod ht⟩

/-- TBE-OP-10631. Fixed-point property, not core-compact, fundamental group with torsion. -/
theorem op10631 : Curated100Frontier10631 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_coreCompact, h.torsion⟩

/-- TBE-OP-10674. Fixed-point property, not separable, fundamental group with torsion. -/
theorem op10674 : Curated100Frontier10674 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.not_separable, h.torsion⟩

/-- TBE-OP-10681. Fixed-point property, not aspherical, not separable. -/
theorem op10681 : Curated100Frontier10681 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.not_separable⟩

/-- TBE-OP-10768. Fixed-point property, not aspherical, cardinality different from
$\mathfrak{c}$. -/
theorem op10768 : Curated100Frontier10768 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_aspherical_prod ha, not_continuum⟩

/-- TBE-OP-10773. Fixed-point property, cardinality different from $\mathfrak{c}$, fundamental
group with torsion. -/
theorem op10773 : Curated100Frontier10773 := by
  exact ⟨S, inferInstance, sierpinski_fixed, not_continuum, not_torsionFree_prod ht⟩

/-- TBE-OP-10851. Fixed-point property, fundamental group with torsion, weight above
$\mathfrak{c}$. -/
theorem op10851 : Curated100Frontier10851 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.torsion, h.weight⟩

/-- TBE-OP-10871. Fixed-point property, not arc connected, fundamental group with torsion. -/
theorem op10871 : Curated100Frontier10871 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.path inferInstance, h.torsion⟩

/-- TBE-OP-10872. Fixed-point property, not arc connected, not aspherical. -/
theorem op10872 : Curated100Frontier10872 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, fun _ ↦ h.path inferInstance, h.asph⟩

/-- TBE-OP-10873. Fixed-point property, not aspherical, weight above $\mathfrak{c}$. -/
theorem op10873 : Curated100Frontier10873 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.weight⟩

/-- TBE-OP-11116. Fixed-point property, not homogeneous, fundamental group with torsion. -/
theorem op11116 : Curated100Frontier11116 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.homogeneous, h.torsion⟩

/-- TBE-OP-11131. Fixed-point property, not aspherical, not homogeneous. -/
theorem op11131 : Curated100Frontier11131 := by
  obtain ⟨X, t, h⟩ := product_properties ha ht
  exact ⟨X, t, h.fixed, h.asph, h.homogeneous⟩

end TopologyByExample.OpenProblems.Solutions.FixedPointProducts
