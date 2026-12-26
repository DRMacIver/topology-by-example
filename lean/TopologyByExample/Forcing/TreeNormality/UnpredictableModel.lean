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
import all TopologyByExample.Forcing.CoherentNormality.SeparationModel

/-!
# The unpredictability principle after forcing with a Souslin tree

We state the unpredictability principle in a transitive model, and we show that it holds in the
extension of any transitive model `N` by a branch of any Souslin tree `S` of `N`.

Given a relation `Q` and a stationary set `E` of the extension, choose for each countable ordinal
`e` a level `z(e)` of the tree, above `e`, whose nodes decide whether `e` belongs to `E` and decide
`Q` at `e` for ordinals below `e`. The set `A` consists of the ordinals `e` for which the branch
takes the value `1` at the coordinate `z(e)`. Let `r` and `h` be functions of the extension. For
club many `e` each node of length `e` above some node `c` of the branch decides `r` and `h` below
`e`, and some such `e` belongs to `E`. The node of the branch of length `z(e)` decides the answers
which `r` gives at `e`, but not whether `e` belongs to `A`, and one of its two immediate successors
forces that the answers do not predict `A` at `e`. By genericity some node of the branch does so for
some `e` in `E`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel CoherentTree PureDelta0

/-- The `m`-th answer which the function `r` gives at `e` is yes. -/
@[expose] def Answers (W Q r e m : ZFSet.{u}) : Prop :=
  ∃ a ∈ e, ∃ i ∈ W, ZFSet.pair a i ∈ r ∧ Rel₄ Q e m a i

/-- The answers of `r` at `e` do not predict whether `e` belongs to `A`. -/
@[expose] def Mispredicts (W w Q A r e : ZFSet.{u}) : Prop :=
  (e ∈ A ∧ ∀ n ∈ w, ∃ m ∈ w, n ∈ m ∧ ¬ Answers W Q r e m) ∨
    (e ∉ A ∧ ∀ n ∈ w, ∃ m ∈ w, n ∈ m ∧ Answers W Q r e m)

/-- The ordinal `e` is positive and closed under `h`. -/
@[expose] def ClosedUnder (W h e : ZFSet.{u}) : Prop :=
  (∃ b ∈ W, b ∈ e) ∧ ∀ b ∈ e, ∀ c ∈ W, ZFSet.pair b c ∈ h → c ∈ e

/-- The function `r` fails to predict `A` at some member of `E` closed under `h`. -/
@[expose] def FailsBelow (W w E Q A r h : ZFSet.{u}) : Prop :=
  ∃ e ∈ W, e ∈ E ∧ ClosedUnder W h e ∧ Mispredicts W w Q A r e

/-- The set `E` is stationary: it has members closed under each function of the class `T`. -/
@[expose] def Stationary (T : Set ZFSet.{u}) (W E : ZFSet.{u}) : Prop :=
  ∀ h ∈ T, ZFSet.IsFunc W W h → ∃ e ∈ W, e ∈ E ∧ ClosedUnder W h e

/-- Some subset of `W` is not predicted on `E` by any function of the class `T`. -/
@[expose] def HasUnpredictableSet (T : Set ZFSet.{u}) (W w E Q : ZFSet.{u}) : Prop :=
  ∃ A ∈ T, A ⊆ W ∧ ∀ r ∈ T, ZFSet.IsFunc W W r → ∀ h ∈ T, ZFSet.IsFunc W W h →
    FailsBelow W w E Q A r h

/-- The unpredictability principle in a transitive model. -/
@[expose] def UnpredictabilityPrincipleIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ E ∈ M, E ⊆ aleph1In M → Stationary M (aleph1In M) E → ∀ Q ∈ M,
    HasUnpredictableSet M (aleph1In M) ZFSet.omega E Q

/-! ### Formulas -/

private theorem answers_def (W Q r e m : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Answers (ρ W) (ρ Q) (ρ r) (ρ e) (ρ m)) :=
  bex e (bex (W + 1) ((pair_mem 1 0 (r + 2)).and (rel₄_def (Q + 2) (e + 2) (m + 2) 1 0)))

private theorem mispredicts_def (W w Q A r e : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Mispredicts (ρ W) (ρ w) (ρ Q) (ρ A) (ρ r) (ρ e)) :=
  ((mem e A).and (ball w (bex (w + 1) ((mem 1 0).and
    (answers_def (W + 2) (Q + 2) (r + 2) (e + 2) 0).not)))).or
  ((mem e A).not.and (ball w (bex (w + 1) ((mem 1 0).and
    (answers_def (W + 2) (Q + 2) (r + 2) (e + 2) 0)))))

private theorem closedUnder_def (W h e : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ClosedUnder (ρ W) (ρ h) (ρ e)) :=
  (bex W (mem 0 (e + 1))).and (ball e (ball (W + 1)
    ((pair_mem 1 0 (h + 2)).imp (mem 0 (e + 2)))))

private theorem failsBelow_def (W w E Q A r h : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      FailsBelow (ρ W) (ρ w) (ρ E) (ρ Q) (ρ A) (ρ r) (ρ h)) :=
  bex W ((mem 0 (E + 1)).and ((closedUnder_def (W + 1) (h + 1) 0).and
    (mispredicts_def (W + 1) (w + 1) (Q + 1) (A + 1) (r + 1) 0)))

private theorem stationary_def (W E : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ Stationary T (ρ W) (ρ E)) :=
  PureFormula.all ((isFunc (W + 1) (W + 1) 0).imp (bex (W + 1) ((mem 0 (E + 2)).and
    (closedUnder_def (W + 2) 1 0)))).toPureFormula

private theorem hasUnpredictableSet_def (W w E Q : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      HasUnpredictableSet T (ρ W) (ρ w) (ρ E) (ρ Q)) :=
  PureFormula.ex ((subset 0 (W + 1)).toPureFormula.and (PureFormula.all
    ((isFunc (W + 2) (W + 2) 0).toPureFormula.imp (PureFormula.all
      ((isFunc (W + 3) (W + 3) 0).imp
        (failsBelow_def (W + 3) (w + 3) (E + 3) (Q + 3) 2 1 0)).toPureFormula))))

/-- A closed sentence expresses the unpredictability principle in each transitive model. -/
theorem UnpredictabilityPrincipleIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M],
      Satisfies M φ ↔ UnpredictabilityPrincipleIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1
    (P := fun T W w ↦ ∀ E ∈ T, E ⊆ W → Stationary T W E →
      ∀ Q ∈ T, HasUnpredictableSet T W w E Q)
    (PureFormula.all ((subset 0 1).toPureFormula.imp ((stationary_def 1 0).imp
      (PureFormula.all (hasUnpredictableSet_def 2 3 1 0)))))
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

/-! ### Forcing -/

variable {N : CTM.{u}} {S : ZFSet.{u}} {hS : S ∈ N.carrier}
  {hT : IsBinarySouslinTreeIn N.carrier S} {b : Set ZFSet.{u}}
  {E E₀ E₁ E₂ E₃ z c s t e : ZFSet.{u}} {R₀ R₂ R₃ : Set ZFSet.{u} → ZFSet.{u}}

local notation "κ" => aleph1In N.carrier

local notation "w" => ZFSet.omega

/-- A node of length greater than `e` which decides whether `e` belongs to the set read from `E₀`,
and decides `Q` at `e` for ordinals below `e`. -/
private def Resolves (S E₀ E e s : ZFSet.{u}) : Prop :=
  e ∈ dom s ∧ (ZFSet.pair s e ∈ E₀ ∨ ∀ t ∈ S, s ⊆ t → ZFSet.pair t e ∉ E₀) ∧
    ∀ a ∈ e, ∀ i ∈ e, ∀ m ∈ w,
    Puts₄ E s e m a i ∨ ∀ t ∈ S, s ⊆ t → ¬ Puts₄ E t e m a i

/-- A choice of levels whose nodes decide `E` and `Q`. -/
private theorem exists_heights (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S)
    (hE₀ : E₀ ∈ N.carrier) (hE : E ∈ N.carrier)
    (hm₀ : ∀ s ∈ S, ∀ t ∈ S, s ⊆ t → ∀ x, ZFSet.pair s x ∈ E₀ → ZFSet.pair t x ∈ E₀)
    (hm : ∀ s ∈ S, ∀ t ∈ S, s ⊆ t → ∀ x, ZFSet.pair s x ∈ E → ZFSet.pair t x ∈ E) :
    ∃ z ∈ N.carrier, ZFSet.IsFunc κ κ z ∧ ∀ g γ, ZFSet.pair g γ ∈ z →
      ∀ s ∈ S, γ ⊆ dom s → Resolves S E₀ E g s := by
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hw : w ∈ N.carrier := omega_mem
  refine Singular.select_rel hκ hκ (by unfold Resolves Puts₄; zfdef) fun g hg ↦ ?_
  have hgN := trans hκ hg
  have hgc := isCountableIn_of_mem_aleph1In hg
  refine hT.exists_level hS (by unfold Resolves Puts₄; zfdef) (fun s hs t ht hst h ↦ ?_)
    fun s hs ↦ ?_
  · refine ⟨finSeqs_subset_dom_of_subset hst h.1, h.2.1.imp (hm₀ s hs t ht hst _) fun h u hu htu ↦
      h u hu fun _ hx ↦ htu (hst hx), fun a ha i hi j hj ↦ ?_⟩
    exact (h.2.2 a ha i hi j hj).imp (hm s hs t ht hst _) fun h u hu hsu ↦
      h u hu fun _ hx ↦ hsu (hst hx)
  obtain ⟨t₀, ht₀, hst₀, hd₀⟩ := exists_long hT hs (succ_mem hg)
  obtain ⟨t, ht, hst, hd, hdec⟩ : ∃ t ∈ S, s ⊆ t ∧ insert g g ⊆ dom t ∧
      (ZFSet.pair t g ∈ E₀ ∨ ∀ u ∈ S, t ⊆ u → ZFSet.pair u g ∉ E₀) := by
    by_cases h : ∃ t ∈ S, t₀ ⊆ t ∧ ZFSet.pair t g ∈ E₀
    · obtain ⟨t, ht, h₀, h⟩ := h
      exact ⟨t, ht, fun _ h ↦ h₀ (hst₀ h), fun _ h ↦ finSeqs_subset_dom_of_subset h₀ (hd₀ h), .inl
        h⟩
    · push Not at h
      exact ⟨t₀, ht₀, hst₀, hd₀, .inr h⟩
  have hI := prod_mem (prod_mem hgN hgN) hw
  obtain ⟨u, hu, htu, h⟩ := hT.exists_settling hS hI
    (isCountableIn_prod (prod_mem hgN hgN) hw (isCountableIn_prod hgN hgN hgc hgc)
      isCountableIn_omega)
    (P := fun x s ↦ ∃ a ∈ g, ∃ i ∈ g, ∃ m ∈ w, x = ZFSet.pair (ZFSet.pair a i) m ∧
      Puts₄ E s g m a i) (by unfold Puts₄; zfdef)
    (fun x _ s hs t ht hst ⟨a, ha, i, hi, j, hj, he, h⟩ ↦
      ⟨a, ha, i, hi, j, hj, he, hm s hs t ht hst _ h⟩) ht
  refine ⟨u, hu, fun _ hx ↦ htu (hst hx), finSeqs_subset_dom_of_subset htu (hd (ZFSet.mem_insert _
    _)),
    hdec.imp (hm₀ t ht u hu htu _) fun h v hv huv ↦ h v hv fun _ hx ↦ huv (htu hx),
    fun a ha i hi j hj ↦ ?_⟩
  rcases h _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩, hj⟩) with
    ⟨a', -, i', -, j', -, he, h⟩ | h
  · obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact .inl h
  · exact .inr fun v hv huv h' ↦ h v hv huv ⟨a, ha, i, hi, j, hj, rfl, h'⟩

/-- The node `s` puts some value of the function read from `E` at `a` which belongs to `x`. -/
private def HasValue (E x a s : ZFSet.{u}) : Prop := ∃ i ∈ x, ZFSet.pair s (ZFSet.pair a i) ∈ E

/-- Above a node which forces the set read to be a function, each node has an extension which
decides the value at a given ordinal and is longer than this value. -/
private theorem exists_hasValue (r : Reading N hS hT (ZFSet.prod κ κ) E₂ R₂)
    (hf : ∀ b (_ : IsGeneric (b3SouslinTreePoset S hS hT) b), c ∈ b → ZFSet.IsFunc κ κ (R₂ b))
    (hc : c ∈ S) (hs : s ∈ S) (hcs : c ⊆ s) (he : e ∈ κ) :
    ∃ t ∈ S, s ⊆ t ∧ HasValue E₂ (dom t) e t := by
  obtain ⟨b, hb, h⟩ := exists_branch hS hT hs
  have hsb := h s hs fun _ h ↦ h
  obtain ⟨i, hi, -⟩ := (hf b hb (h c hc hcs)).2 e he
  have hz := (hf b hb (h c hc hcs)).1 hi
  obtain ⟨t, ht, h'⟩ := (r.read b hb _ hz).mp hi
  obtain ⟨u, hu, hsu, htu⟩ : ∃ u ∈ S, s ⊆ u ∧ t ⊆ u := by
    rcases (isBranch_of_isGeneric hS hT hb).chain s hsb t ht with hst | hst
    · exact ⟨t, hb.subset ht, hst, fun _ h ↦ h⟩
    · exact ⟨s, hs, fun _ h ↦ h, hst⟩
  obtain ⟨v, hv, huv, hd⟩ := exists_long hT hu (succ_mem (ZFSet.pair_mem_prod.mp hz).2)
  exact ⟨v, hv, fun _ h ↦ huv (hsu h), i, hd (ZFSet.mem_insert _ _),
    r.mono t (hb.subset ht) v hv (fun _ h ↦ huv (htu h)) _ h'⟩

/-- The node `s` is longer than `c` and, if it lies above `c`, it decides the values at `a` of the
two functions, which are smaller than its length. -/
private def KnowsBoth (E₂ E₃ c a s : ZFSet.{u}) : Prop :=
  dom c ∈ dom s ∧ (c ⊆ s → HasValue E₂ (dom s) a s ∧ HasValue E₃ (dom s) a s)

private theorem HasValue.mono (hm : ∀ s ∈ S, ∀ t ∈ S, s ⊆ t → ∀ x, ZFSet.pair s x ∈ E →
    ZFSet.pair t x ∈ E) (hs : s ∈ S) (ht : t ∈ S) (hst : s ⊆ t) {a : ZFSet.{u}}
    (h : HasValue E (dom s) a s) : HasValue E (dom t) a t :=
  let ⟨i, hi, h⟩ := h
  ⟨i, finSeqs_subset_dom_of_subset hst hi, hm s hs t ht hst _ h⟩

/-- A function such that the nodes of length `e` above `c` decide the two functions below `e` if
`e` is closed under it. -/
private theorem exists_bound (r₂ : Reading N hS hT (ZFSet.prod κ κ) E₂ R₂)
    (r₃ : Reading N hS hT (ZFSet.prod κ κ) E₃ R₃)
    (hf₂ : ∀ b (_ : IsGeneric (b3SouslinTreePoset S hS hT) b), c ∈ b → ZFSet.IsFunc κ κ (R₂ b))
    (hf₃ : ∀ b (_ : IsGeneric (b3SouslinTreePoset S hS hT) b), c ∈ b → ZFSet.IsFunc κ κ (R₃ b))
    (hc : c ∈ S) :
    ∃ h ∈ N.carrier, ZFSet.IsFunc κ κ h ∧ ∀ a γ, ZFSet.pair a γ ∈ h →
      ∀ s ∈ S, γ ⊆ dom s → KnowsBoth E₂ E₃ c a s := by
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hE₂ := r₂.mem
  have hE₃ := r₃.mem
  have hcN := trans hS hc
  refine Singular.select_rel hκ hκ (by unfold KnowsBoth HasValue; zfdef) fun a ha ↦ ?_
  have haN := trans hκ ha
  refine hT.exists_level hS (by unfold KnowsBoth HasValue; zfdef)
    (fun s hs t ht hst h ↦ ?_) fun s hs ↦ ?_
  · refine ⟨finSeqs_subset_dom_of_subset hst h.1, fun hct ↦ ?_⟩
    have hd := (isOrdinal_aleph1In.mem (hT.isOrdinal_dom hs)).isTransitive _ h.1
    have hcs := TreePoset.subset_of_dom (TreePoset.tree_isFunction hT ht) hct hst hd
    exact ⟨(h.2 hcs).1.mono r₂.mono hs ht hst, (h.2 hcs).2.mono r₃.mono hs ht hst⟩
  obtain ⟨u, hu, hsu, hd⟩ := exists_long hT hs (succ_mem (hT.isOrdinal_dom hc))
  have hcu' := hd (ZFSet.mem_insert _ _)
  by_cases hcu : c ⊆ u
  · obtain ⟨v, hv, huv, h⟩ := exists_hasValue r₂ hf₂ hc hu hcu ha
    obtain ⟨x, hx, hvx, h'⟩ := exists_hasValue r₃ hf₃ hc hv (fun _ h ↦ huv (hcu h)) ha
    exact ⟨x, hx, fun _ h ↦ hvx (huv (hsu h)), finSeqs_subset_dom_of_subset hvx
    (finSeqs_subset_dom_of_subset huv hcu'),
      fun _ ↦ ⟨h.mono r₂.mono hv hx hvx, h'⟩⟩
  · exact ⟨u, hu, hsu, hcu', fun h ↦ (hcu h).elim⟩

/-- The node `t` puts a pair of a value of `r` and a member of `Q` which make the `m`-th answer at
`e` yes. -/
private def Says (E₁ E₂ t e m : ZFSet.{u}) : Prop :=
  ∃ a ∈ e, ∃ i ∈ e, ZFSet.pair t (ZFSet.pair a i) ∈ E₂ ∧ Puts₄ E₁ t e m a i

/-- The node `t` forces that the answers at `e` do not predict the test set. -/
private def Refutes (κ' S E₀ E₁ E₂ E₃ z t : ZFSet.{u}) : Prop :=
  ∃ e ∈ κ', (∃ b ∈ κ', b ∈ e) ∧ ZFSet.pair t e ∈ E₀ ∧ Resolves S E₀ E₁ e t ∧
    (∀ a ∈ e, HasValue E₂ e a t) ∧ (∀ a ∈ e, HasValue E₃ e a t) ∧ ∃ ζ ∈ κ', ZFSet.pair e ζ ∈ z ∧
      ((ZFSet.pair ζ (zfNat 1) ∈ t ∧ ∀ n ∈ w, ∃ m ∈ w, n ∈ m ∧ ¬ Says E₁ E₂ t e m) ∨
        (ZFSet.pair ζ (zfNat 0) ∈ t ∧ ∀ n ∈ w, ∃ m ∈ w, n ∈ m ∧ Says E₁ E₂ t e m))

/-- Each node of a branch which gives a stationary set has an extension which refutes a
prediction. -/
private theorem exists_refutes (hb : IsGeneric (b3SouslinTreePoset S hS hT) b)
    (r₀ : Reading N hS hT κ E₀ R₀) (hst : Stationary (N.extend _ hb).carrier κ (R₀ b))
    (r₂ : Reading N hS hT (ZFSet.prod κ κ) E₂ R₂)
    (r₃ : Reading N hS hT (ZFSet.prod κ κ) E₃ R₃)
    (hf₂ : ∀ b (_ : IsGeneric (b3SouslinTreePoset S hS hT) b), c ∈ b → ZFSet.IsFunc κ κ (R₂ b))
    (hf₃ : ∀ b (_ : IsGeneric (b3SouslinTreePoset S hS hT) b), c ∈ b → ZFSet.IsFunc κ κ (R₃ b))
    (hm₁ : ∀ s ∈ S, ∀ t ∈ S, s ⊆ t → ∀ x, ZFSet.pair s x ∈ E₁ → ZFSet.pair t x ∈ E₁)
    (hzf : ZFSet.IsFunc κ κ z)
    (hzs : ∀ g γ, ZFSet.pair g γ ∈ z → ∀ s ∈ S, γ ⊆ dom s → Resolves S E₀ E₁ g s) (hcb : c ∈ b) :
    ∃ t ∈ S, c ⊆ t ∧ Refutes κ S E₀ E₁ E₂ E₃ z t := by
  have ho := isOrdinal_aleph1In (M := N.carrier)
  have hc := hb.subset hcb
  obtain ⟨h, hh, hhf, hhs⟩ := exists_bound r₂ r₃ hf₂ hf₃ hc
  obtain ⟨e, he, heE, ⟨a₀, -, ha₀⟩, hcl⟩ :=
    hst h (subset_genericExtension _ hb.one_mem hh) hhf
  obtain ⟨ζ, heζ, -⟩ := hzf.2 e he
  have hζ := (ZFSet.pair_mem_prod.mp (hzf.1 heζ)).2
  have hbr := isBranch_of_isGeneric hS hT hb
  obtain ⟨s', hs', hd'⟩ := hbr.cofinal ζ hζ
  obtain ⟨s, hs, hds, hss⟩ := TreePoset.exists_restrict hT (hb.subset hs') hζ hd'
  have hsb := hbr.down s' hs' s hs hss
  have hres := hzs e ζ heζ s hs (hds ▸ fun _ h ↦ h)
  have hseE := (r₀.mem_iff hb hsb he hres.2.1).mp heE
  have hes : e ∈ dom s := hres.1
  have hso := ho.mem (hT.isOrdinal_dom hs)
  have hcs : c ⊆ s := by
    obtain ⟨γ, hγ, -⟩ := hhf.2 a₀ (ho.isTransitive _ he ha₀)
    have hγe := hcl a₀ ha₀ γ (ZFSet.pair_mem_prod.mp (hhf.1 hγ)).2 hγ
    exact subset_of_dom_mem hb hcb hsb (hhs a₀ γ hγ s hs
      (hso.isTransitive _ (hso.isTransitive _ hes hγe))).1 fun _ h ↦ h
  -- the values of the two functions below `e`
  have hval {a} (ha : a ∈ e) : HasValue E₂ e a s ∧ HasValue E₃ e a s := by
    obtain ⟨γ, hγ, -⟩ := hhf.2 a (ho.isTransitive _ he ha)
    have hγκ := (ZFSet.pair_mem_prod.mp (hhf.1 hγ)).2
    have hγe := hcl a ha γ hγκ hγ
    obtain ⟨s', hs', hd', hss⟩ := TreePoset.exists_restrict hT hs hγκ
      (hso.isTransitive _ (hso.isTransitive _ hes hγe))
    have hk := hhs a γ hγ s' hs' (hd' ▸ fun _ h ↦ h)
    have hcs' : c ⊆ s' := TreePoset.subset_of_dom (TreePoset.tree_isFunction hT hs) hcs hss
      ((ho.mem (hT.isOrdinal_dom hs')).isTransitive _ hk.1)
    have hde : dom s' ⊆ e := hd' ▸ (ho.mem he).isTransitive _ hγe
    exact ⟨let ⟨i, hi, h⟩ := (hk.2 hcs').1; ⟨i, hde hi, r₂.mono s' hs' s hs hss _ h⟩,
      let ⟨i, hi, h⟩ := (hk.2 hcs').2; ⟨i, hde hi, r₃.mono s' hs' s hs hss _ h⟩⟩
  -- the values of the function are unique
  have huniq {t a i j} (ht : t ∈ S) (hct : c ⊆ t) (ha : a ∈ e) (hi : i ∈ e) (hj : j ∈ e)
      (h₁ : ZFSet.pair t (ZFSet.pair a i) ∈ E₂) (h₂ : ZFSet.pair t (ZFSet.pair a j) ∈ E₂) :
      i = j := by
    obtain ⟨b, hb, h⟩ := exists_branch hS hT ht
    have hκ {x} (hx : x ∈ e) := ho.isTransitive _ he hx
    have htb := h t ht fun _ h ↦ h
    exact (isFunction_of_isFunc (hf₂ b hb (h c hc hct))).2 _ _ _
      (r₂.of_mem hb htb (ZFSet.pair_mem_prod.mpr ⟨hκ ha, hκ hi⟩) h₁)
      (r₂.of_mem hb htb (ZFSet.pair_mem_prod.mpr ⟨hκ ha, hκ hj⟩) h₂)
  -- the successors of `s` give the same answers
  have hext {ε} (hε : ε ∈ zfNat.{u} 2) : ∃ t ∈ S, c ⊆ t ∧ ZFSet.pair ζ ε ∈ t ∧
      ZFSet.pair t e ∈ E₀ ∧ Resolves S E₀ E₁ e t ∧
      (∀ a ∈ e, HasValue E₂ e a t) ∧ (∀ a ∈ e, HasValue E₃ e a t) ∧
      ∀ m ∈ w, Says E₁ E₂ t e m ↔ Says E₁ E₂ s e m := by
    have hs₁ := hT.2.2.2.1 s hs ε hε
    rw [hds] at hs₁
    have hst : s ⊆ insert (ZFSet.pair ζ ε) s := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
    have hct : c ⊆ insert (ZFSet.pair ζ ε) s := fun _ h ↦ hst (hcs h)
    refine ⟨_, hs₁, hct, ZFSet.mem_insert _ _, r₀.mono s hs _ hs₁ hst _ hseE,
      hzs e ζ heζ _ hs₁ (hds.symm.subset.trans (finSeqs_subset_dom_of_subset hst)),
      fun a ha ↦ ?_, fun a ha ↦ ?_, fun m hm ↦ ?_⟩
    · obtain ⟨i, hi, h⟩ := (hval ha).1
      exact ⟨i, hi, r₂.mono s hs _ hs₁ hst _ h⟩
    · obtain ⟨i, hi, h⟩ := (hval ha).2
      exact ⟨i, hi, r₃.mono s hs _ hs₁ hst _ h⟩
    constructor
    · rintro ⟨a, ha, i, hi, h₁, h₂⟩
      obtain ⟨j, hj, h⟩ := (hval ha).1
      obtain rfl := huniq hs₁ hct ha hi hj h₁ (r₂.mono s hs _ hs₁ hst _ h)
      exact ⟨a, ha, i, hi, h, (hres.2.2 a ha i hi m hm).resolve_right fun h ↦ h _ hs₁ hst h₂⟩
    · rintro ⟨a, ha, i, hi, h₁, h₂⟩
      exact ⟨a, ha, i, hi, r₂.mono s hs _ hs₁ hst _ h₁, hm₁ s hs _ hs₁ hst _ h₂⟩
  have hne : ∃ b ∈ κ, b ∈ e := ⟨a₀, ho.isTransitive _ he ha₀, ha₀⟩
  by_cases hcase : ∀ n ∈ w, ∃ m ∈ w, n ∈ m ∧ Says E₁ E₂ s e m
  · obtain ⟨t, ht, hct, hζt, h₀, h₁, h₂, h₃, h₄⟩ := hext (mem_zfNat_two.mpr (.inl rfl))
    refine ⟨t, ht, hct, e, he, hne, h₀, h₁, h₂, h₃, ζ, hζ, heζ, .inr ⟨hζt, fun n hn ↦ ?_⟩⟩
    obtain ⟨m, hm, hnm, h⟩ := hcase n hn
    exact ⟨m, hm, hnm, (h₄ m hm).mpr h⟩
  · obtain ⟨t, ht, hct, hζt, h₀, h₁, h₂, h₃, h₄⟩ := hext (mem_zfNat_two.mpr (.inr rfl))
    refine ⟨t, ht, hct, e, he, hne, h₀, h₁, h₂, h₃, ζ, hζ, heζ, .inl ⟨hζt, fun n hn ↦ ?_⟩⟩
    push Not at hcase
    obtain ⟨n₀, hn₀, hno⟩ := hcase
    obtain ⟨m, hm, hnm, hnm₀⟩ : ∃ m ∈ w, n ∈ m ∧ n₀ ∈ m := by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨n₀, rfl⟩ := mem_omega_iff.mp hn₀
      exact ⟨_, zfNat_mem_omega (max n n₀ + 1), zfNat_mem_iff.mpr (by omega),
        zfNat_mem_iff.mpr (by omega)⟩
    exact ⟨m, hm, hnm, mt (h₄ m hm).mp (hno m hm hnm₀)⟩

/-- **The unpredictability principle after forcing with a Souslin tree.** -/
theorem unpredictabilityPrincipleIn_extend (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) :
    UnpredictabilityPrincipleIn (N.extend _ hb).carrier := by
  intro E hE hEκ hst Q hQ
  rw [ccc_aleph1In_eq N _ (b3SouslinTreePoset_hasCCC S hS hT) hb] at hst hEκ ⊢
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
  have hκκ := prod_mem hκ hκ
  obtain ⟨E₁, R₁, r₁, rfl, -⟩ := exists_reading (Φ := fun _ _ _ A ↦ A = A)
    (PureDelta0.eq 2 2).toPureFormula hb hκ hw (prod_mem (prod_mem hκ hw) hκκ) hQ rfl
  obtain ⟨E₀, R₀, r₀, rfl, -⟩ := exists_reading (Φ := fun _ _ _ A ↦ A = A)
    (PureDelta0.eq 2 2).toPureFormula hb hκ hw hκ hE rfl
  obtain ⟨z, hz, hzf, hzs⟩ := exists_heights hS hT r₀.mem r₁.mem r₀.mono r₁.mono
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
  refine ⟨A, hA, ZFSet.sep_subset, fun r hr hrf h hh hhf ↦ ?_⟩
  obtain ⟨E₂, R₂, r₂, rfl, s₂, hs₂, hf₂⟩ := exists_reading
    (Φ := fun _ κ' _ A ↦ ZFSet.IsFunc κ' κ' A) (PureDelta0.isFunc 0 0 2).toPureFormula
    hb hκ hw hκκ hr hrf
  obtain ⟨E₃, R₃, r₃, rfl, s₃, hs₃, hf₃⟩ := exists_reading
    (Φ := fun _ κ' _ A ↦ ZFSet.IsFunc κ' κ' A) (PureDelta0.isFunc 0 0 2).toPureFormula
    hb hκ hw hκκ hh hhf
  have hE₀ := r₀.mem
  have hE₁ := r₁.mem
  have hE₂ := r₂.mem
  have hE₃ := r₃.mem
  obtain ⟨s₀, hs₀, h₂, h₃⟩ : ∃ s₀ ∈ b, s₂ ⊆ s₀ ∧ s₃ ⊆ s₀ := by
    rcases hbr.chain s₂ hs₂ s₃ hs₃ with h | h
    exacts [⟨s₃, hs₃, h, fun _ h ↦ h⟩, ⟨s₂, hs₂, fun _ h ↦ h, h⟩]
  obtain ⟨t, ht, e, he, hne, htE, hres, hv₂, hv₃, ζ, hζ, heζ, hcase⟩ :=
    (meets_or_avoids hb hs₀ (Q := Refutes κ S E₀ E₁ E₂ E₃ z)
      (by unfold Refutes Resolves HasValue Says Puts₄; zfdef)).resolve_right
      fun ⟨c, hc, h₀c, hcn⟩ ↦ by
        have hdown {b' x} (hb' : IsGeneric (b3SouslinTreePoset S hS hT) b') (hx : x ∈ b)
            (hxs : x ⊆ s₀) (h : c ∈ b') : x ∈ b' :=
          (isBranch_of_isGeneric hS hT hb').down c h x (hb.subset hx) fun _ h ↦ h₀c (hxs h)
        obtain ⟨t, ht, hct, h⟩ := exists_refutes hb r₀ hst r₂ r₃
          (fun b' hb' h ↦ hf₂ b' hb' (hdown hb' hs₂ h₂ h))
          (fun b' hb' h ↦ hf₃ b' hb' (hdown hb' hs₃ h₃ h)) r₁.mono hzf hzs hc
        exact hcn t ht hct h
  have hκe {x} (hx : x ∈ e) : x ∈ κ := ho.isTransitive _ he hx
  -- the answers are those given by the node `t`
  have hsays {m} (hm : m ∈ w) : Answers κ (R₁ b) (R₂ b) e m ↔ Says E₁ E₂ t e m := by
    have hq {a i} (ha : a ∈ e) (hi : i ∈ e) : ZFSet.pair (ZFSet.pair e m) (ZFSet.pair a i) ∈
        ZFSet.prod (ZFSet.prod κ w) (ZFSet.prod κ κ) :=
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨he, hm⟩,
        ZFSet.pair_mem_prod.mpr ⟨hκe ha, hκe hi⟩⟩
    constructor
    · rintro ⟨a, ha, i, -, hai, h⟩
      obtain ⟨j, hj, h'⟩ := hv₂ a ha
      obtain rfl := (isFunction_of_isFunc hrf).2 _ _ _
        (r₂.of_mem hb ht (ZFSet.pair_mem_prod.mpr ⟨hκe ha, hκe hj⟩) h') hai
      exact ⟨a, ha, j, hj, h', (r₁.mem_iff hb ht (hq ha hj) (hres.2.2 a ha j hj m hm)).mp h⟩
    · rintro ⟨a, ha, i, hi, h₁, h₂⟩
      exact ⟨a, ha, i, hκe hi, r₂.of_mem hb ht (ZFSet.pair_mem_prod.mpr ⟨hκe ha, hκe hi⟩) h₁,
        r₁.of_mem hb ht (hq ha hi) h₂⟩
  refine ⟨e, he, r₀.of_mem hb ht he htE, ⟨hne, fun a ha i _ hai ↦ ?_⟩, ?_⟩
  · obtain ⟨j, hj, h'⟩ := hv₃ a ha
    exact (isFunction_of_isFunc hhf).2 _ _ _
      (r₃.of_mem hb ht (ZFSet.pair_mem_prod.mpr ⟨hκe ha, hκe hj⟩) h') hai ▸ hj
  rcases hcase with ⟨hζt, h⟩ | ⟨hζt, h⟩
  · refine .inl ⟨ZFSet.mem_sep.mpr ⟨he, t, hBm.mpr ht, ζ, hζ, heζ, hζt⟩, fun n hn ↦ ?_⟩
    obtain ⟨m, hm, hnm, h⟩ := h n hn
    exact ⟨m, hm, hnm, mt (hsays hm).mp h⟩
  · refine .inr ⟨fun heA ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨-, s, hs, δ, -, hδ, h₁⟩ := ZFSet.mem_sep.mp heA
      obtain rfl := hzu heζ hδ
      exact absurd (zfNat_injective (hval (hBm.mp hs) ht h₁ hζt)) (by decide)
    · obtain ⟨m, hm, hnm, h⟩ := h n hn
      exact ⟨m, hm, hnm, (hsays hm).mpr h⟩

end TopologyByExample.Forcing.CoherentNormality
