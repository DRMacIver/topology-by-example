/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentNormality.Internal
public import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.Layer014
import TopologyByExample.Forcing.Layer026
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.TreePoset.Nodes
import TopologyByExample.Forcing.CoherentNormality.Decide
import TopologyByExample.Forcing.CoherentNormality.Reading

/-!
# The separation principle after forcing with a Souslin tree

Let `S` be a Souslin tree in a transitive model `N`. Then the separation principle holds in the
extension of `N` by a branch of `S`.

Given a relation `E` of the extension, choose for each countable ordinal `g` a level `z(g)` of the
tree, above `g`, whose nodes decide `E` between `g` and smaller ordinals. The test set `A` consists
of the ordinals `g` for which the branch takes the value `1` at the coordinate `z(g)`. Let `p` be a
function which separates `A` from its complement, and let `c` be a node of the branch no extension
of which provides a counterexample to this. If `d` is closed under a suitable function then the node
of the branch of length `z(g)`, where `g ≥ d`, decides `A` and `p` below `d`, but not whether `g`
belongs to `A`. If `p` did not separate `g` from the ordinals below `d` for any value of `p(g)`,
then the witnesses for this would be cofinal in `A` or in its complement, and one of the two
immediate successors of the node would have an extension which provides a counterexample.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel CoherentTree

variable {N : CTM.{u}} {S : ZFSet.{u}} {hS : S ∈ N.carrier}
  {hT : IsBinarySouslinTreeIn N.carrier S} {b : Set ZFSet.{u}} {E E₁ E₂ z c s t g : ZFSet.{u}}
  {R₁ R₂ : Set ZFSet.{u} → ZFSet.{u}}

local notation "κ" => aleph1In N.carrier

local notation "w" => ZFSet.omega

/-- The node `s` puts the quadruple into the relation read from `E`. -/
private def Puts₄ (E s a i b j : ZFSet.{u}) : Prop :=
  ZFSet.pair s (ZFSet.pair (ZFSet.pair a i) (ZFSet.pair b j)) ∈ E

/-- Each node has extensions of each countable length. -/
private theorem exists_long (hT : IsBinarySouslinTreeIn N.carrier S) (hs : s ∈ S) {α : ZFSet.{u}}
    (hα : α ∈ κ) : ∃ t ∈ S, s ⊆ t ∧ α ⊆ dom t := by
  have ho := isOrdinal_aleph1In (M := N.carrier)
  have hd := hT.isOrdinal_dom hs
  by_cases h : dom s ⊆ α
  · obtain ⟨t, ht, rfl, hst⟩ := hT.2.2.2.2.1 s hs α hα h
    exact ⟨t, ht, hst, fun _ h ↦ h⟩
  refine ⟨s, hs, fun _ h ↦ h, ?_⟩
  rcases (ho.mem hd).mem_trichotomous (ho.mem hα) with h' | h' | h'
  · exact (h ((ho.mem hα).isTransitive _ h')).elim
  · exact (h (h' ▸ fun _ h ↦ h)).elim
  · exact (ho.mem hd).isTransitive _ h'

private theorem succ_mem {α : ZFSet.{u}} (h : α ∈ κ) : insert α α ∈ κ :=
  isLimitOrdinal_aleph1In.2.2 α h

/-- A node of length greater than `g` which decides `E` between `g` and smaller ordinals. -/
private def Settles (S E g s : ZFSet.{u}) : Prop :=
  g ∈ dom s ∧ ∀ a ∈ g, ∀ i ∈ w, ∀ j ∈ w, Puts₄ E s a i g j ∨ ∀ t ∈ S, s ⊆ t → ¬ Puts₄ E t a i g j

/-- A choice of levels whose nodes decide `E`. -/
private theorem exists_levels (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S)
    (hE : E ∈ N.carrier)
    (hm : ∀ s ∈ S, ∀ t ∈ S, s ⊆ t → ∀ x, ZFSet.pair s x ∈ E → ZFSet.pair t x ∈ E) :
    ∃ z ∈ N.carrier, ZFSet.IsFunc κ κ z ∧ ∀ g γ, ZFSet.pair g γ ∈ z →
      ∀ s ∈ S, γ ⊆ dom s → Settles S E g s := by
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hw : w ∈ N.carrier := omega_mem
  refine Singular.select_rel hκ hκ (by unfold Settles Puts₄; zfdef) fun g hg ↦ ?_
  have hgN := trans hκ hg
  refine hT.exists_level hS (by unfold Settles Puts₄; zfdef) (fun s hs t ht hst h ↦ ?_)
    fun s hs ↦ ?_
  · refine ⟨finSeqs_subset_dom_of_subset hst h.1, fun a ha i hi j hj ↦ ?_⟩
    exact (h.2 a ha i hi j hj).imp (hm s hs t ht hst _) fun h u hu hsu ↦
      h u hu fun _ hx ↦ hsu (hst hx)
  obtain ⟨t, ht, hst, hd⟩ := exists_long hT hs (succ_mem hg)
  have hI := prod_mem (prod_mem hgN hw) hw
  obtain ⟨u, hu, htu, h⟩ := hT.exists_settling hS hI
    (isCountableIn_prod (prod_mem hgN hw) hw (isCountableIn_prod hgN hw
      (isCountableIn_of_mem_aleph1In hg) isCountableIn_omega) isCountableIn_omega)
    (P := fun x s ↦ ∃ a ∈ g, ∃ i ∈ w, ∃ j ∈ w, x = ZFSet.pair (ZFSet.pair a i) j ∧
      Puts₄ E s a i g j) (by unfold Puts₄; zfdef)
    (fun x _ s hs t ht hst ⟨a, ha, i, hi, j, hj, he, h⟩ ↦
      ⟨a, ha, i, hi, j, hj, he, hm s hs t ht hst _ h⟩) ht
  refine ⟨u, hu, fun _ hx ↦ htu (hst hx), finSeqs_subset_dom_of_subset htu (hd (ZFSet.mem_insert _
    _)),
    fun a ha i hi j hj ↦ ?_⟩
  rcases h _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩, hj⟩) with
    ⟨a', -, i', -, j', -, he, h⟩ | h
  · obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact .inl h
  · exact .inr fun v hv huv h' ↦ h v hv huv ⟨a, ha, i, hi, j, hj, rfl, h'⟩

/-- The node `t` provides two ordinals, one in the test set and one outside, which `p` does not
separate. -/
private def Fails (κ' E₁ E₂ z t : ZFSet.{u}) : Prop :=
  ∃ a ∈ κ', ∃ b ∈ κ', ∃ i ∈ w, ∃ j ∈ w, ∃ γ ∈ κ', ∃ δ ∈ κ', ZFSet.pair a γ ∈ z ∧
    ZFSet.pair b δ ∈ z ∧ ZFSet.pair γ (zfNat 1) ∈ t ∧ ZFSet.pair δ (zfNat 0) ∈ t ∧
    ZFSet.pair t (ZFSet.pair a i) ∈ E₂ ∧ ZFSet.pair t (ZFSet.pair b j) ∈ E₂ ∧
    (Puts₄ E₁ t a i b j ∨ Puts₄ E₁ t b j a i)

/-- The node `s` lies above `c` and decides the value of `p` at `b` and whether `b` belongs to the
test set. -/
private def Knows (κ' E₂ z c b s : ZFSet.{u}) : Prop :=
  dom c ∈ dom s ∧ (∀ δ ∈ κ', ZFSet.pair b δ ∈ z → δ ∈ dom s) ∧
    (c ⊆ s → ∃ i ∈ w, ZFSet.pair s (ZFSet.pair b i) ∈ E₂)

/-- Above a node which forces `p` to be a function, each node has an extension which decides the
value at a given ordinal. -/
private theorem exists_value (r : Reading N hS hT (ZFSet.prod κ w) E₂ R₂)
    (hf : ∀ b (_ : IsGeneric (b3SouslinTreePoset S hS hT) b), c ∈ b → ZFSet.IsFunc κ w (R₂ b))
    (hc : c ∈ S) (hs : s ∈ S) (hcs : c ⊆ s) (hg : g ∈ κ) :
    ∃ t ∈ S, s ⊆ t ∧ ∃ i ∈ w, ZFSet.pair t (ZFSet.pair g i) ∈ E₂ := by
  obtain ⟨b, hb, h⟩ := exists_branch hS hT hs
  obtain ⟨i, hi, -⟩ := (hf b hb (h c hc hcs)).2 g hg
  have hz := (hf b hb (h c hc hcs)).1 hi
  obtain ⟨t, ht, h'⟩ := (r.read b hb _ hz).mp hi
  have hi := (ZFSet.pair_mem_prod.mp hz).2
  rcases (isBranch_of_isGeneric hS hT hb).chain s (h s hs fun _ h ↦ h) t ht with hst | hst
  · exact ⟨t, hb.subset ht, hst, i, hi, h'⟩
  · exact ⟨s, hs, fun _ h ↦ h, i, hi, r.mono t (hb.subset ht) s hs hst _ h'⟩

/-- The function under which the ordinals `d` are closed. -/
private theorem exists_closure (r : Reading N hS hT (ZFSet.prod κ w) E₂ R₂)
    (hf : ∀ b (_ : IsGeneric (b3SouslinTreePoset S hS hT) b), c ∈ b → ZFSet.IsFunc κ w (R₂ b))
    (hc : c ∈ S) (hz : z ∈ N.carrier) (hzf : ZFSet.IsFunc κ κ z) :
    ∃ h ∈ N.carrier, ZFSet.IsFunc κ κ h ∧ ∀ a γ, ZFSet.pair a γ ∈ h →
      ∀ s ∈ S, γ ⊆ dom s → Knows κ E₂ z c a s := by
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hw : w ∈ N.carrier := omega_mem
  have hE := r.mem
  have hcN := trans hS hc
  refine Singular.select_rel hκ hκ (by unfold Knows; zfdef) fun a ha ↦ ?_
  have haN := trans hκ ha
  refine hT.exists_level hS (by unfold Knows; zfdef) (fun s hs t ht hst h ↦ ?_) fun s hs ↦ ?_
  · refine ⟨finSeqs_subset_dom_of_subset hst h.1, fun δ hδ h' ↦ finSeqs_subset_dom_of_subset hst
    (h.2.1 δ hδ h'), fun hct ↦ ?_⟩
    have hd := (isOrdinal_aleph1In.mem (hT.isOrdinal_dom hs)).isTransitive _ h.1
    have hcs := TreePoset.subset_of_dom (TreePoset.tree_isFunction hT ht) hct hst hd
    obtain ⟨i, hi, h⟩ := h.2.2 hcs
    exact ⟨i, hi, r.mono s hs t ht hst _ h⟩
  obtain ⟨δ, hδ, hδu⟩ := hzf.2 a ha
  obtain ⟨t, ht, hst, hd⟩ := exists_long hT hs (succ_mem (hT.isOrdinal_dom hc))
  obtain ⟨u, hu, htu, hd'⟩ := exists_long hT ht (succ_mem (ZFSet.pair_mem_prod.mp (hzf.1 hδ)).2)
  have key {v} (huv : u ⊆ v) : dom c ∈ dom v ∧ ∀ δ ∈ κ, ZFSet.pair a δ ∈ z → δ ∈ dom v :=
    ⟨finSeqs_subset_dom_of_subset huv (finSeqs_subset_dom_of_subset htu (hd (ZFSet.mem_insert _
      _))), fun δ' _ h ↦
      hδu δ' h ▸ finSeqs_subset_dom_of_subset huv (hd' (ZFSet.mem_insert _ _))⟩
  have hsu : s ⊆ u := fun _ h ↦ htu (hst h)
  by_cases hcu : c ⊆ u
  · obtain ⟨v, hv, huv, h⟩ := exists_value r hf hc hu hcu ha
    exact ⟨v, hv, fun _ h ↦ huv (hsu h), (key huv).1, (key huv).2, fun _ ↦ h⟩
  · exact ⟨u, hu, hsu, (key fun _ h ↦ h).1, (key fun _ h ↦ h).2, fun h ↦ (hcu h).elim⟩

/-- **The separation principle after forcing with a Souslin tree.** -/
theorem separationPrincipleIn_extend (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S)
    (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) :
    SeparationPrincipleIn (N.extend _ hb).carrier := by
  intro E hE hmono
  rw [ccc_aleph1In_eq N _ (b3SouslinTreePoset_hasCCC S hS hT) hb] at hmono ⊢
  have hNK : N.carrier ⊆ (N.extend _ hb).carrier := subset_genericExtension _ hb.one_mem
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hw : w ∈ N.carrier := omega_mem
  have ho := isOrdinal_aleph1In (M := N.carrier)
  have hκK := hNK hκ
  have hSK := hNK hS
  have h1N : zfNat.{u} 1 ∈ N.carrier := trans hw (zfNat_mem_omega 1)
  have h0N : zfNat.{u} 0 ∈ N.carrier := trans hw (zfNat_mem_omega 0)
  have h1K := hNK h1N
  have hbr := isBranch_of_isGeneric hS hT hb
  have hκw := prod_mem hκ hw
  obtain ⟨E₁, R₁, r₁, rfl, -⟩ := exists_reading (Φ := fun _ _ _ A ↦ A = A)
    (PureDelta0.eq 2 2).toPureFormula hb hκ hw (prod_mem hκw hκw) hE rfl
  obtain ⟨z, hz, hzf, hzs⟩ := exists_levels hS hT r₁.mem r₁.mono
  have hzK := hNK hz
  have hzu {g γ γ'} (h : ZFSet.pair g γ ∈ z) (h' : ZFSet.pair g γ' ∈ z) : γ = γ' :=
    (isFunction_of_isFunc hzf).2 _ _ _ h h'
  let B := genericSet (b3SouslinTreePoset S hS hT) b
  have hB : B ∈ (N.extend _ hb).carrier := genericSet_mem_genericExtension _ hb.toIsFilter
  have hBm {s} : s ∈ B ↔ s ∈ b := mem_genericSet hb.subset
  -- two nodes of the branch take the same values
  have hval {s t x y y'} (hs : s ∈ b) (ht : t ∈ b) (h : ZFSet.pair x y ∈ s)
      (h' : ZFSet.pair x y' ∈ t) : y = y' := by
    rcases hbr.chain s hs t ht with hst | hst
    · exact (TreePoset.tree_isFunction hT (hb.subset ht)).2 _ _ _ (hst h) h'
    · exact (TreePoset.tree_isFunction hT (hb.subset hs)).2 _ _ _ h (hst h')
  let A := ZFSet.sep (fun g ↦ ∃ s ∈ B, ∃ γ ∈ κ,
    ZFSet.pair g γ ∈ z ∧ ZFSet.pair γ (zfNat 1) ∈ s) κ
  have hA : A ∈ (N.extend _ hb).carrier := sep_mem_of_definable (by zfdef) hκK
  refine ⟨A, hA, ZFSet.sep_subset, fun p hp hpf hpA ↦ ?_⟩
  obtain ⟨E₂, R₂, r₂, rfl, s₀, hs₀, hf₀⟩ := exists_reading
    (Φ := fun _ κ' w' A ↦ ZFSet.IsFunc κ' w' A) (PureDelta0.isFunc 0 1 2).toPureFormula
    hb hκ hw hκw hp hpf
  have hE₁ := r₁.mem
  have hE₂ := r₂.mem
  -- a node without extensions which provide a counterexample
  obtain ⟨c, hc, h₀c, hcn⟩ := (meets_or_avoids hb hs₀ (Q := Fails κ E₁ E₂ z)
    (by unfold Fails Puts₄; zfdef)).resolve_left fun ⟨t, ht, a, ha, b', hb', i, hi, j, hj, γ, hγ,
      δ, hδ, haz, hbz, h₁, h₀, hai, hbj, h⟩ ↦ by
    have haA : a ∈ A := ZFSet.mem_sep.mpr ⟨ha, t, hBm.mpr ht, γ, hγ, haz, h₁⟩
    have hbA : b' ∉ A := fun h ↦ by
      obtain ⟨-, s, hs, δ', -, hδ', h₁⟩ := ZFSet.mem_sep.mp h
      obtain rfl := hzu hbz hδ'
      exact absurd (zfNat_injective (hval (hBm.mp hs) ht h₁ h₀)) (by decide)
    have hai' := ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩
    have hbj' := ZFSet.pair_mem_prod.mpr ⟨hb', hj⟩
    obtain ⟨hn₁, hn₂⟩ := hpA a haA b' hb' hbA i hi j hj (r₂.of_mem hb ht hai' hai)
      (r₂.of_mem hb ht hbj' hbj)
    exact h.elim (fun h ↦ hn₁ (r₁.of_mem hb ht (ZFSet.pair_mem_prod.mpr ⟨hai', hbj'⟩) h))
      fun h ↦ hn₂ (r₁.of_mem hb ht (ZFSet.pair_mem_prod.mpr ⟨hbj', hai'⟩) h)
  have hcS := hb.subset hc
  have hfc (b') (hb' : IsGeneric (b3SouslinTreePoset S hS hT) b') (h : c ∈ b') :
      ZFSet.IsFunc κ w (R₂ b') :=
    hf₀ b' hb' ((isBranch_of_isGeneric hS hT hb').down c h s₀ (hb.subset hs₀) h₀c)
  obtain ⟨h, hh, hhf, hhs⟩ := exists_closure r₂ hfc hcS hz hzf
  refine ⟨h, hNK hh, hhf, fun d hd hcl g hg hgd ↦ ?_⟩
  rcases ZFSet.eq_empty_or_nonempty d with rfl | ⟨a₀, ha₀⟩
  · exact ⟨_, zfNat_mem_omega 0, fun a ha ↦ (ZFSet.notMem_empty _ ha).elim⟩
  have hdg : d ⊆ g := by
    rcases (ho.mem hd).mem_trichotomous (ho.mem hg) with h | h | h
    exacts [(ho.mem hg).isTransitive _ h, h ▸ fun _ h ↦ h, (hgd h).elim]
  -- the node of the branch at the level `z(g)`
  obtain ⟨ζ, hgζ, -⟩ := hzf.2 g hg
  have hζ := (ZFSet.pair_mem_prod.mp (hzf.1 hgζ)).2
  obtain ⟨s', hs', hd'⟩ := hbr.cofinal ζ hζ
  obtain ⟨s, hs, hds, hss⟩ := TreePoset.exists_restrict hT (hb.subset hs') hζ hd'
  have hsb := hbr.down s' hs' s hs hss
  have hset := hzs g ζ hgζ s hs (hds ▸ fun _ h ↦ h)
  have hdκ {a} (ha : a ∈ d) : a ∈ κ := ho.isTransitive _ hd ha
  have hknow {a} (ha : a ∈ d) : Knows κ E₂ z c a s := by
    obtain ⟨γ, hγ, -⟩ := hhf.2 a (hdκ ha)
    have hγd := hcl a ha γ (ZFSet.pair_mem_prod.mp (hhf.1 hγ)).2 hγ
    have hso := ho.mem (hT.isOrdinal_dom hs)
    exact hhs a γ hγ s hs (hso.isTransitive _ (hso.isTransitive _ hset.1 (hdg hγd)))
  have hcs : c ⊆ s := subset_of_dom_mem hb hc hsb (hknow ha₀).1 fun _ h ↦ h
  by_contra hno
  push Not at hno
  -- an extension of an immediate successor of the node
  have hext {ε} (hε : ε ∈ zfNat.{u} 2) : ∃ t ∈ S, s ⊆ t ∧ ZFSet.pair ζ ε ∈ t ∧ ∃ j ∈ w,
      ZFSet.pair t (ZFSet.pair g j) ∈ E₂ := by
    have hs₁ := hT.2.2.2.1 s hs ε hε
    rw [hds] at hs₁
    obtain ⟨t, ht, hst, h⟩ := exists_value r₂ hfc hcS hs₁
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ (hcs h)) hg
    exact ⟨t, ht, fun _ h ↦ hst (ZFSet.mem_insert_of_mem _ h), hst (ZFSet.mem_insert _ _), h⟩
  -- what the node knows about an ordinal below `d`
  have hputs {t a i j} (ht : t ∈ S) (hst : s ⊆ t) (ha : a ∈ d) (hi : i ∈ w) (hj : j ∈ w)
      (hap : ZFSet.pair a i ∈ R₂ b) (h : Rel₄ (R₁ b) a i g j) :
      ZFSet.pair t (ZFSet.pair a i) ∈ E₂ ∧ Puts₄ E₁ t a i g j := by
    have hai := ZFSet.pair_mem_prod.mpr ⟨hdκ ha, hi⟩
    have hgj := ZFSet.pair_mem_prod.mpr ⟨hg, hj⟩
    obtain ⟨i', hi', h'⟩ := (hknow ha).2.2 hcs
    have he : i' = i := (isFunction_of_isFunc hpf).2 _ _ _
      (r₂.of_mem hb hsb (ZFSet.pair_mem_prod.mpr ⟨hdκ ha, hi'⟩) h') hap
    exact ⟨r₂.mono s hs t ht hst _ (he ▸ h'), r₁.mono s hs t ht hst _
      ((r₁.mem_iff hb hsb (ZFSet.pair_mem_prod.mpr ⟨hai, hgj⟩)
        (hset.2 a (hdg ha) i hi j hj)).mp h)⟩
  have hbit {a} (ha : a ∈ d) : ∃ δ ∈ κ, ZFSet.pair a δ ∈ z ∧ ∃ y ∈ zfNat.{u} 2,
      ZFSet.pair δ y ∈ s := by
    obtain ⟨δ, hδ, -⟩ := hzf.2 a (hdκ ha)
    have hδκ := (ZFSet.pair_mem_prod.mp (hzf.1 hδ)).2
    obtain ⟨y, hy⟩ := mem_dom.mp ((hknow ha).2.1 δ hδκ hδ)
    obtain ⟨α, -, hf⟩ := hT.1 s hs
    exact ⟨δ, hδκ, hδ, y, (ZFSet.pair_mem_prod.mp (hf.1 hy)).2, hy⟩
  by_cases hcase : ∀ j ∈ w, ∃ a ∈ d, a ∈ A ∧ ∃ i ∈ w, ZFSet.pair a i ∈ R₂ b ∧ Rel₄ (R₁ b) a i g j
  · obtain ⟨t, ht, hst, hζt, j, hj, hgj⟩ := hext (mem_zfNat_two.mpr (.inl rfl))
    obtain ⟨a, ha, haA, i, hi, hap, h⟩ := hcase j hj
    obtain ⟨h₁, h₂⟩ := hputs ht hst ha hi hj hap h
    obtain ⟨δ, hδ, haδ, y, -, hy⟩ := hbit ha
    obtain ⟨-, s₁, hs₁, δ', -, hδ', h'⟩ := ZFSet.mem_sep.mp haA
    obtain rfl := hzu haδ hδ'
    obtain rfl := hval hsb (hBm.mp hs₁) hy h'
    exact hcn t ht (fun _ h ↦ hst (hcs h)) ⟨a, hdκ ha, g, hg, i, hi, j, hj, δ, hδ, ζ, hζ, haδ, hgζ,
      hst hy, hζt, h₁, hgj, .inl h₂⟩
  push Not at hcase
  obtain ⟨j₀, hj₀, hj₀n⟩ := hcase
  obtain ⟨t, ht, hst, hζt, j, hj, hgj⟩ := hext (mem_zfNat_two.mpr (.inr rfl))
  obtain ⟨j₁, hj₁, h₀₁, h₁₁⟩ : ∃ j₁ ∈ w, j₀ ⊆ j₁ ∧ j ⊆ j₁ := by
    have hoj := isOrdinal_omega.mem hj
    have hoj₀ := isOrdinal_omega.mem hj₀
    rcases hoj.mem_trichotomous hoj₀ with h | h | h
    · exact ⟨j₀, hj₀, fun _ h ↦ h, hoj₀.isTransitive _ h⟩
    · exact ⟨j₀, hj₀, fun _ h ↦ h, h ▸ fun _ h ↦ h⟩
    · exact ⟨j, hj, hoj.isTransitive _ h, fun _ h ↦ h⟩
  obtain ⟨a, ha, i, hi, hap, h⟩ := hno j₁ hj₁
  have hmon {j'} (hj' : j' ∈ w) (h' : j' ⊆ j₁) : Rel₄ (R₁ b) a i g j' :=
    hmono a (hdκ ha) i hi g hg j₁ hj₁ i hi j' hj' (fun _ h ↦ h) h' h
  have haA : a ∉ A := fun h' ↦ hj₀n a ha h' i hi hap (hmon hj₀ h₀₁)
  obtain ⟨h₁, h₂⟩ := hputs ht hst ha hi hj hap (hmon hj h₁₁)
  obtain ⟨δ, hδ, haδ, y, hy2, hy⟩ := hbit ha
  rcases mem_zfNat_two.mp hy2 with rfl | rfl
  · exact hcn t ht (fun _ h ↦ hst (hcs h)) ⟨g, hg, a, hdκ ha, j, hj, i, hi, ζ, hζ, δ, hδ, hgζ, haδ,
      hζt, hst hy, hgj, h₁, .inr h₂⟩
  · exact haA (ZFSet.mem_sep.mpr ⟨hdκ ha, s, hBm.mpr hsb, δ, hδ, haδ, hy⟩)

end TopologyByExample.Forcing.CoherentNormality
