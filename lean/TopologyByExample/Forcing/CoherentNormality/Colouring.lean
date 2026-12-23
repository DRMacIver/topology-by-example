/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Poset
public import TopologyByExample.Forcing.CoherentNormality.Internal
import all TopologyByExample.Forcing.CoherentTree.Poset
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Layer026
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CoherentNormality.Finite
import TopologyByExample.Forcing.CoherentNormality.Sparse
import TopologyByExample.Forcing.CoherentNormality.Thin

/-!
# The colouring principle after forcing with a coherent Souslin tree

Let `S` be a coherent Souslin tree in a transitive model `N` in which Martin's axiom at `ℵ₁` holds
for the posets whose product with `S` is ccc. Then the colouring principle of Gruenhage and
Koszmider holds in the extension of `N` by a branch of `S`.

The conditions are finite partial functions which give colours to triples of a countable ordinal
`a`, a minimal node deciding the section at `a` and a natural number, such that triples in conflict
receive different colours. Conflicts are sparse in each extension by a branch, so the product of
this poset with `S` is ccc. The colour of `a` in the extension is the colour of the triple of `a`,
the node in the branch and `0`, and by genericity there are arbitrarily large numbers whose triples
receive the same colour.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel CoherentTree SouslinPair

/-- **Martin's axiom for a definable family of requirements.** The requirements are indexed by a set
of size at most `ℵ₁`. -/
theorem exists_directed {N : Set ZFSet.{u}} [TransitiveModel N] {T Q : ForcingPoset N}
    (hMA : MartinAxiomFor N T) (hprod : HasCCC N (b3ProdPoset Q T))
    (hQ : HasInjectionIn N Q.P (aleph1In N)) {I : ZFSet.{u}} (hI : I ∈ N)
    (hIi : HasInjectionIn N I (aleph1In N)) {Θ : ZFSet.{u} → ZFSet.{u} → Prop}
    (hΘ : Definable2 N Θ) (hd : ∀ i ∈ I, ∀ p ∈ Q.P, ∃ q ∈ Q.P, Q.Le q p ∧ Θ i q) :
    ∃ H ∈ N, H ⊆ Q.P ∧ (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ i ∈ I, ∃ p ∈ H, Θ i p := by
  have hP := Q.P_mem
  have hPP := powersetIn_mem hP
  let R (i A : ZFSet.{u}) : Prop := (∀ p ∈ A, p ∈ Q.P ∧ Θ i p) ∧ ∀ p ∈ Q.P, Θ i p → p ∈ A
  have hR : Definable2 N R := by
    unfold R
    zfdef [hΘ]
  have he {i A} (h : R i A) : A = ZFSet.sep (Θ i) Q.P :=
    ZFSet.ext fun p ↦ ⟨fun hp ↦ ZFSet.mem_sep.mpr (h.1 p hp), fun hp ↦
      h.2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
  let F := ZFSet.sep (fun A ↦ ∃ i ∈ I, R i A) (powersetIn N Q.P)
  have hF : F ∈ N := sep_mem_of_definable (by zfdef [hR]) hPP
  have hFi {i} (hi : i ∈ I) : ZFSet.sep (Θ i) Q.P ∈ F ∧ R i (ZFSet.sep (Θ i) Q.P) := by
    have hiN := TransitiveModel.trans hI hi
    have h : R i (ZFSet.sep (Θ i) Q.P) :=
      ⟨fun p hp ↦ ZFSet.mem_sep.mp hp, fun p hp h ↦ ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
    exact ⟨ZFSet.mem_sep.mpr ⟨(mem_powersetIn hP).mpr
      ⟨sep_mem_of_definable (by zfdef [hΘ]) hP, ZFSet.sep_subset⟩, i, hi, h⟩, h⟩
  have hFinj : HasInjectionIn N F (aleph1In N) := by
    refine hasInjectionIn_trans hF hI aleph1In_mem (hasInjectionIn_of_hasSurjectionIn hF hI ?_) hIi
    obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hI hF hR fun i hi ↦ ⟨_, hFi hi⟩
    refine ⟨g, hg, hgf, fun A hA ↦ ?_⟩
    obtain ⟨-, i, hi, h⟩ := ZFSet.mem_sep.mp hA
    obtain ⟨A', hA', -⟩ := hgf.2 i hi
    exact ⟨i, hi, (he h).trans (he (hgs i A' hA')).symm ▸ hA'⟩
  obtain ⟨H, hH, hHP, -, -, hdir, hm⟩ := hMA Q hprod hQ F hF hFinj fun A hA p hp ↦ by
    obtain ⟨-, i, hi, h⟩ := ZFSet.mem_sep.mp hA
    obtain ⟨q, hq, hqp, hΘ⟩ := hd i hi p hp
    exact ⟨q, h.2 q hq hΘ, hqp⟩
  refine ⟨H, hH, hHP, hdir, fun i hi ↦ ?_⟩
  obtain ⟨p, hp, h⟩ := hm _ (hFi hi).1
  exact ⟨p, hp, (ZFSet.mem_sep.mp h).2⟩

variable {N : CTM.{u}} {S E s₀ : ZFSet.{u}} {hS : S ∈ N.carrier}
  {hT : IsBinarySouslinTreeIn N.carrier S} {b : Set ZFSet.{u}} {R : Set ZFSet.{u} → ZFSet.{u}}

/-- The triple with ordinal and node `x` and number `0` is in conflict with a triple to which `p`
gives the colour `n`. -/
private def Clash (N : CTM.{u}) (S E s₀ x n p : ZFSet.{u}) : Prop :=
  ∃ y ∈ triples N S E s₀, ZFSet.pair y n ∈ p ∧
    (ZFSet.pair (ZFSet.pair x ∅) y ∈ conflicts N S E s₀ ∨
      ZFSet.pair y (ZFSet.pair x ∅) ∈ conflicts N S E s₀)

/-- A condition can be extended by giving the colour `n` to a triple with a large number. -/
private theorem exists_extension (r : ColourReading N hS hT E s₀ R) {a s n k p : ZFSet.{u}}
    (hx : ZFSet.pair a s ∈ nodes N S E s₀) (hn : n ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega)
    (hp : p ∈ colourConditions N.carrier (triples N S E s₀) (conflicts N S E s₀))
    (hcl : ¬ Clash N S E s₀ (ZFSet.pair a s) n p) :
    ∃ m ∈ ZFSet.omega, k ∈ m ∧ insert (ZFSet.pair (code a s m) n) p ∈
      colourConditions N.carrier (triples N S E s₀) (conflicts N S E s₀) := by
  have hX := r.triples_mem
  have hκ : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  obtain ⟨ha, hs, hd, -⟩ := mem_nodes.mp hx
  obtain ⟨hpN, hpY, hpf, hpD⟩ := (mem_colourConditions hX).mp hp
  have hnN := trans hw hn
  have haN := trans hκ ha
  have hsN := trans hS hs
  let F := ZFSet.sep (fun c ↦ c ≠ a ∧ ∃ t ∈ S, ∃ m ∈ ZFSet.omega, ZFSet.pair (code c t m) n ∈ p)
    (aleph1In N.carrier)
  have hF : F ∈ N.carrier := sep_mem_of_definable (by unfold code; zfdef) hκ
  have hFf : Set.Finite {x | x ∈ F} := by
    choose! t _ m _ h using fun c (hc : c ∈ F) ↦ (ZFSet.mem_sep.mp hc).2.2
    exact Set.Finite.of_injOn (f := fun c ↦ ZFSet.pair (code c (t c) (m c)) n) (fun c hc ↦ h c hc)
      (fun c _ c' _ h ↦ (code_inj (ZFSet.pair_inj.mp h).1).1) (CohenSymmetry.finite_out hpf)
  obtain ⟨b, hb, hbs⟩ := exists_branch hS hT hs
  have hsb := hbs s hs fun _ h ↦ h
  have hFK : F ∈ (N.extend _ hb).carrier := subset_genericExtension _ hb.one_mem hF
  obtain ⟨m, hm, hkm, h⟩ := (r.hyp b hb (hbs s₀ r.node hd.1)).2 a ha F hFK ZFSet.sep_subset
    ((smallIn_iff hFK).mpr hFf)
    (fun h ↦ (ZFSet.mem_sep.mp h).2.1 rfl) k hk
  have hc : code a s m ∈ triples N S E s₀ := code_mem_triples.mpr ⟨hx, hm⟩
  have hz : ZFSet.pair (code a s m) n ∈ N.carrier := pair_mem (trans hX hc) hnN
  -- the new triple has no conflict with a triple of colour `n`
  have hno {y} (hy : y ∈ triples N S E s₀) (hyp : ZFSet.pair y n ∈ p) :
      ZFSet.pair (code a s m) y ∉ conflicts N S E s₀ ∧
        ZFSet.pair y (code a s m) ∉ conflicts N S E s₀ := by
    obtain ⟨c, hcκ, t, ht, m', hm', rfl⟩ := exists_code hy
    refine ⟨fun h' ↦ ?_, fun h' ↦ hcl ⟨_, hy, hyp, .inr ?_⟩⟩
    · obtain ⟨-, -, hne, h'⟩ := pair_mem_conflicts.mp h'
      exact h c (ZFSet.mem_sep.mpr ⟨hcκ, hne.symm, t, ht, m', hm', hyp⟩)
        ((r.rel_iff_of_decides hb hsb hd ha hm hcκ).mpr h')
    · obtain ⟨-, -, h'⟩ := pair_mem_conflicts.mp h'
      exact pair_mem_conflicts.mpr ⟨hy, code_mem_triples.mpr ⟨hx, zfNat_mem_omega 0⟩, h'⟩
  refine ⟨m, hm, hkm, (mem_colourConditions hX).mpr ⟨insert_mem hz hpN, fun z h ↦ ?_,
    isFiniteIn_insert hz hpN hpf, fun u hu v hv huv ↦ ?_⟩⟩
  · rcases ZFSet.mem_insert_iff.mp h with rfl | h
    · exact ZFSet.pair_mem_prod.mpr ⟨hc, hn⟩
    exact hpY h
  obtain ⟨y, hy, z, hz', l, -, rfl, rfl, hD⟩ := mem_colourOrder.mp huv
  rcases ZFSet.mem_insert_iff.mp hu with hu' | hu' <;>
    rcases ZFSet.mem_insert_iff.mp hv with hv' | hv'
  · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hu'
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hv'
    exact (pair_mem_conflicts.mp hD).2.2.1 rfl
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu'
    exact (hno hz' hv').1 hD
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hv'
    exact (hno hy hu').2 hD
  exact hpD _ hu' _ hv' huv

/-- The relation read from a branch has a colouring. -/
private theorem exists_colouring (hc : Coherent S)
    (hMA : MartinAxiomFor N.carrier (b3SouslinTreePoset S hS hT))
    (r : ColourReading N hS hT E s₀ R) (hb : IsGeneric (b3SouslinTreePoset S hS hT) b)
    (hs₀ : s₀ ∈ b) :
    HasColouring (N.extend _ hb).carrier (aleph1In N.carrier) ZFSet.omega (R b) := by
  have hX := r.triples_mem
  have hD := r.conflicts_mem
  have hV := r.nodes_mem
  have hκ : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  have h0N : (∅ : ZFSet.{u}) ∈ N.carrier := trans hw h0
  let Q := colourPoset N.carrier (triples N S E s₀) (conflicts N S E s₀) hX hD
  have hprod : HasCCC N.carrier (b3ProdPoset Q (b3SouslinTreePoset S hS hT)) :=
    prod_hasCCC_of_thinIn (b3SouslinTreePoset_hasCCC S hS hT) fun H hH ↦
      Sparse.thinIn (subset_genericExtension _ hH.one_mem) fun Y₁ hY₁ Y₂ hY₂ h₁ h₂ hu₁ hu₂ ↦
        r.exists_sparse hc hH hY₁ hY₂ h₁ h₂ hu₁ hu₂
  have hXw := prod_mem hX hw
  have hI : HasInjectionIn N.carrier (ZFSet.prod (triples N S E s₀) ZFSet.omega)
      (aleph1In N.carrier) := by
    have hs := omega_subset_alephNatIn (M := N.carrier) 1
    exact hasInjectionIn_trans hXw (prod_mem hκ hκ) hκ (hasInjectionIn_prod_map hX hw hκ hκ
      r.triples_hasInjectionIn (hasInjectionIn_of_subset hw hs))
      (hasInjectionIn_card_prod_self hκ isCardinalIn_aleph1In hs)
  -- the requirement for `((x, n), k)`
  let Θ (i p : ZFSet.{u}) : Prop := ∃ x ∈ nodes N S E s₀, ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
    i = ZFSet.pair (ZFSet.pair x n) k ∧
      (∃ l ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair x ∅) l ∈ p) ∧
      (Clash N S E s₀ x n p ∨ ∃ m ∈ ZFSet.omega, k ∈ m ∧ ZFSet.pair (ZFSet.pair x m) n ∈ p)
  have hΘ : Definable2 N.carrier Θ := by
    unfold Θ Clash
    zfdef
  obtain ⟨H, hH, hHP, hdir, hm⟩ := exists_directed hMA hprod
    (hasInjectionIn_colourPoset r.triples_hasInjectionIn) hXw hI hΘ fun i hi p hp ↦ by
      obtain ⟨y, hy, k, hk, rfl⟩ := ZFSet.mem_prod.mp hi
      obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨-, a, -, s, -, rfl, -⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨q, hq, hqp⟩ := coloured_dense (hD := hD) (code_mem_triples.mpr ⟨hx, h0⟩)
        (fun h ↦ (pair_mem_conflicts.mp h).2.2.1 rfl) p hp
      obtain ⟨hqP, l, hl, hql⟩ := ZFSet.mem_sep.mp hq
      by_cases hcl : Clash N S E s₀ (ZFSet.pair a s) n q
      · exact ⟨q, hqP, hqp, _, hx, n, hn, k, hk, rfl, ⟨l, hl, hql⟩, .inl hcl⟩
      obtain ⟨m, hm, hkm, hq'⟩ := exists_extension r hx hn hk hqP hcl
      refine ⟨_, hq', colourPoset_le_iff.mpr ⟨hq', hp, fun z hz ↦ ZFSet.mem_insert_of_mem _
        ((colourPoset_le_iff.mp hqp).2.2 hz)⟩, _, hx, n, hn, k, hk, rfl,
        ⟨l, hl, ZFSet.mem_insert_of_mem _ hql⟩, .inr ⟨m, hm, hkm, ZFSet.mem_insert _ _⟩⟩
  -- triples with the same colour are not in conflict
  have hfree {x y n} (hx : x ∈ triples N S E s₀) (hy : y ∈ triples N S E s₀)
      (hn : n ∈ ZFSet.omega) (hxn : ZFSet.pair x n ∈ ZFSet.sUnion H)
      (hyn : ZFSet.pair y n ∈ ZFSet.sUnion H) : ZFSet.pair x y ∉ conflicts N S E s₀ := by
    intro h
    obtain ⟨p, hp, hxp⟩ := ZFSet.mem_sUnion.mp hxn
    obtain ⟨q, hq, hyq⟩ := ZFSet.mem_sUnion.mp hyn
    obtain ⟨t, ht, htp, htq⟩ := hdir p hp q hq
    exact ((mem_colourConditions hX).mp (hHP ht)).2.2.2 _ ((colourPoset_le_iff.mp htp).2.2 hxp) _
      ((colourPoset_le_iff.mp htq).2.2 hyq) (mem_colourOrder.mpr ⟨x, hx, y, hy, n, hn, rfl, rfl, h⟩)
  have hNK : N.carrier ⊆ (N.extend _ hb).carrier := subset_genericExtension _ hb.one_mem
  have hU := hNK (sUnion_mem hH)
  have hκK := hNK hκ
  have hwK := hNK hw
  have h0K := hNK h0N
  have hVK := hNK hV
  have hg : genericSet (b3SouslinTreePoset S hS hT) b ∈ (N.extend _ hb).carrier :=
    genericSet_mem_genericExtension _ hb.toIsFilter
  have hgm {z} : z ∈ genericSet (b3SouslinTreePoset S hS hT) b ↔ z ∈ b :=
    mem_genericSet hb.subset
  obtain ⟨c, hcK, hcf, hcs⟩ := Singular.select_rel hκK hwK (R := fun a n ↦
    ∃ s ∈ genericSet (b3SouslinTreePoset S hS hT) b, ZFSet.pair a s ∈ nodes N S E s₀ ∧
      ZFSet.pair (code a s ∅) n ∈ ZFSet.sUnion H) (by unfold code; zfdef) fun a ha ↦ by
    obtain ⟨s, hs, hx⟩ := r.exists_node hb hs₀ ha
    obtain ⟨p, hp, x, -, n, -, k, -, he, ⟨l, hl, h⟩, -⟩ := hm (ZFSet.pair (code a s ∅) ∅)
      (ZFSet.pair_mem_prod.mpr ⟨code_mem_triples.mpr ⟨hx, h0⟩, h0⟩)
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).1
    exact ⟨l, hl, s, hgm.mpr hs, hx, ZFSet.mem_sUnion.mpr ⟨p, hp, h⟩⟩
  refine ⟨c, hcK, hcf, fun a ha k hk ↦ ?_⟩
  obtain ⟨n, han, hun⟩ := hcf.2 a ha
  have hn := (ZFSet.pair_mem_prod.mp (hcf.1 han)).2
  obtain ⟨s, hs, hx, hsn⟩ := hcs a n han
  have hs := hgm.mp hs
  have hx0 : code a s ∅ ∈ triples N S E s₀ := code_mem_triples.mpr ⟨hx, h0⟩
  obtain ⟨p, hp, x, -, n', -, k', -, he, -, h⟩ := hm (ZFSet.pair (code a s n) k)
    (ZFSet.pair_mem_prod.mpr ⟨code_mem_triples.mpr ⟨hx, hn⟩, hk⟩)
  obtain ⟨hx', rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx'
  rcases h with ⟨y, hy, hyp, h⟩ | ⟨m, hm, hkm, h⟩
  · have hyU := ZFSet.mem_sUnion.mpr ⟨p, hp, hyp⟩
    exact (h.elim (hfree hx0 hy hn hsn hyU) (hfree hy hx0 hn hyU hsn)).elim
  refine ⟨m, hm, hkm, fun a' ha' hne ⟨n', hn', h₁, h₂⟩ hR ↦ ?_⟩
  obtain rfl := (hun n' h₁).trans (hun n han).symm
  obtain ⟨t, ht, hy, htn⟩ := hcs a' _ h₂
  exact hfree (code_mem_triples.mpr ⟨hx, hm⟩) (code_mem_triples.mpr ⟨hy, h0⟩) hn
    (ZFSet.mem_sUnion.mpr ⟨p, hp, h⟩) htn (pair_mem_conflicts.mpr
      ⟨code_mem_triples.mpr ⟨hx, hm⟩, code_mem_triples.mpr ⟨hy, h0⟩, hne.symm,
        (r.rel_iff_of_decides hb hs (mem_nodes.mp hx).2.2.1 ha hm ha').mp hR⟩)

/-- **The colouring principle after forcing with a coherent Souslin tree.** -/
theorem colouringPrincipleIn_extend (hc : Coherent S)
    (hMA : MartinAxiomFor N.carrier (b3SouslinTreePoset S hS hT))
    (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) :
    ColouringPrincipleIn (N.extend _ hb).carrier := by
  intro A hA h
  have h1 := ccc_aleph1In_eq N _ (b3SouslinTreePoset_hasCCC S hS hT) hb
  rw [h1] at h ⊢
  obtain ⟨E, R, r, rfl, s₀, hs₀, hyp⟩ := exists_reading (colouringHypotheses_def 0 1 2) hb
    aleph1In_mem omega_mem (prod_mem (prod_mem aleph1In_mem omega_mem) aleph1In_mem) hA h
  exact exists_colouring hc hMA ⟨r, hb.subset hs₀, hyp⟩ hb hs₀

end TopologyByExample.Forcing.CoherentNormality
