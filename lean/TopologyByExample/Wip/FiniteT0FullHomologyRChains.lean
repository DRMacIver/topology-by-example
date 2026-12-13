/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.HomologyGluing

/-!
# The chain complex of the order complex with coefficients in a commutative ring

This file redoes the rational constructions of `TopologyByExample.Slices.FiniteT0.Lefschetz` and
`TopologyByExample.Slices.FiniteT0.HomologyChains` with coefficients in an arbitrary commutative
ring `R`. For a partial order `α`, `ChainSpace R α k` is the free `R`-module on the chains of `α`
with `k` points, and `boundary R α k` is the usual alternating face map, the sign of the face
opposite `x` being `(-1) ^ #{y ∈ s | y < x}`. Together they form the augmented chain complex of the
order complex of `α` (degree `0` is spanned by the empty chain). The proof of `∂ ∘ ∂ = 0`
(`boundary_comp_boundary`) pairs the term for removing `x` then `y` with the term for removing `y`
then `x`, so it needs no division by `2`.

The non-augmented complex `orderChainComplex R P` has the chains of `n + 1` points in degree `n`.
For a partial order with the upper-set topology, sending a chain to its singular simplex
(`TopologyByExample.OrderHomology.simplex`) is a chain map `comparison R P` to the singular chains
with coefficients in `R`, natural for order embeddings. Its being a quasi-isomorphism is proved in
`TopologyByExample.Wip.FiniteT0FullHomologyRGluing`.

For `R = ℚ` every definition here is the rational one: `orderChainComplex_rat` and
`comparison_rat` hold by `rfl`.

## Main definitions

* `OrderHomologyR.ChainSpace`, `OrderHomologyR.boundary`: the augmented chain complex.
* `OrderHomologyR.OrderComplexAcyclic`: exactness of the augmented complex (vanishing reduced
  homology of the order complex with coefficients in `R`).
* `OrderHomologyR.orderChainComplex`, `OrderHomologyR.orderChainMap`: the non-augmented complex
  and the chain maps of order embeddings.
* `OrderHomologyR.comparison`: the comparison chain map to singular chains.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Convexity Set Topology

universe u

namespace TopologyByExample.OrderHomologyR

open TopologyByExample.FiniteT0.Lefschetz (Chain rankIn)

variable (R : Type) [CommRing R]

/-- The degree-`k` term of the augmented chain complex of the order complex with coefficients in
`R`: the free `R`-module on the chains with `k` points. -/
abbrev ChainSpace (α : Type u) [PartialOrder α] (k : ℕ) : Type u := Chain α k →₀ R

variable {α : Type u} [PartialOrder α]

open Classical in
/-- The basis vector of a finite set, `0` unless it is a chain with `k` points. -/
def vec (k : ℕ) (t : Finset α) : ChainSpace R α k :=
  if h : IsChain (· ≤ ·) (t : Set α) ∧ t.card = k then Finsupp.single ⟨t, h.1, h.2⟩ 1 else 0

open Classical in
/-- The sign `(-1) ^ #{y ∈ s | y < x}` of the face of `s` opposite `x`. -/
def sign (s : Finset α) (x : α) : R := (-1) ^ (s.filter (· < x)).card

variable (α) in
open Classical in
/-- The boundary map of the augmented chain complex of the order complex:
`∂ s = ∑ x ∈ s, (-1) ^ #{y ∈ s | y < x} • (s \ {x})`. -/
def boundary (k : ℕ) : ChainSpace R α (k + 1) →ₗ[R] ChainSpace R α k :=
  Finsupp.linearCombination R fun s ↦
    ∑ x ∈ s.carrier, sign R s.carrier x • vec R k (s.carrier.erase x)

/-! ### Basic lemmas -/

theorem sign_eq_rankIn (s : Finset α) (x : α) : sign R s x = (-1) ^ rankIn s x := rfl

theorem vec_eq_single {k : ℕ} (s : Chain α k) : vec R k s.carrier = Finsupp.single s 1 := by
  unfold vec
  rw [dite_eq_left ⟨s.isChain, s.card_eq⟩]

open Classical in
theorem boundary_single {k : ℕ} (s : Chain α (k + 1)) :
    boundary R α k (Finsupp.single s 1) =
      ∑ x ∈ s.carrier, sign R s.carrier x • vec R k (s.carrier.erase x) := by
  simp [boundary]

open Classical in
theorem boundary_vec {k : ℕ} {t : Finset α}
    (ht : IsChain (· ≤ ·) (t : Set α)) (hk : t.card = k + 1) :
    boundary R α k (vec R (k + 1) t) = ∑ x ∈ t, sign R t x • vec R k (t.erase x) := by
  rw [show t = (⟨t, ht, hk⟩ : Chain α (k + 1)).carrier from rfl, vec_eq_single, boundary_single]

open Classical in
/-- Removing a point `x` of a chain changes the sign of the face opposite `y ≠ x` exactly when
`x < y`. -/
theorem sign_erase {s : Finset α} {x y : α} (hx : x ∈ s) :
    sign R (s.erase x) y = if x < y then -sign R s y else sign R s y := by
  unfold sign
  have : (s.erase x).filter (· < y) = (s.filter (· < y)).erase x := by
    ext z
    simp only [Finset.mem_filter, Finset.mem_erase]
    tauto
  rw [this]
  split_ifs with h
  · have hmem : x ∈ s.filter (· < y) := Finset.mem_filter.mpr ⟨hx, h⟩
    rw [Finset.card_erase_of_mem hmem]
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_lt (Finset.card_pos.mpr ⟨x, hmem⟩)
    rw [hm]
    simp [pow_succ]
  · rw [Finset.erase_eq_of_notMem (s := s.filter (· < y)) (a := x)
      (fun h' ↦ h (Finset.mem_filter.mp h').2)]

/-! ### `∂ ∘ ∂ = 0` -/

theorem boundary_boundary_single {k : ℕ} (s : Chain α (k + 2)) :
    boundary R α k (boundary R α (k + 1) (Finsupp.single s 1)) = 0 := by
  classical
  rw [boundary_single, map_sum]
  have hterm (x : α) (hx : x ∈ s.carrier) :
      boundary R α k (sign R s.carrier x • vec R (k + 1) (s.carrier.erase x)) =
      ∑ y ∈ s.carrier, if y = x then 0 else
        (sign R s.carrier x * sign R (s.carrier.erase x) y) •
          vec R k ((s.carrier.erase x).erase y) := by
    rw [map_smul, boundary_vec R (s.isChain.mono (by simp))
      (by rw [Finset.card_erase_of_mem hx, s.card_eq]; rfl),
      Finset.smul_sum, ← Finset.sum_erase_add _ _ hx, ite_eq_left rfl, add_zero]
    refine Finset.sum_congr rfl fun y hy ↦ ?_
    rw [ite_eq_right (Finset.ne_of_mem_erase hy), smul_smul]
  rw [Finset.sum_congr rfl hterm]
  set G : α → α → ChainSpace R α k := fun x y ↦ if y = x then 0 else
    (sign R s.carrier x * sign R (s.carrier.erase x) y) • vec R k ((s.carrier.erase x).erase y)
  have hanti (x y : α) (hx : x ∈ s.carrier) (hy : y ∈ s.carrier) : G x y = -G y x := by
    simp only [G]
    by_cases hxy : y = x
    · subst hxy
      simp
    rw [ite_eq_right hxy, ite_eq_right (Ne.symm hxy), sign_erase R hx, sign_erase R hy,
      Finset.erase_right_comm]
    rcases s.isChain.total hx hy with h | h
    · have hlt : x < y := lt_of_le_of_ne h (Ne.symm hxy)
      rw [ite_eq_left hlt, ite_eq_right (not_lt_of_gt hlt), ← neg_smul]
      congr 1
      ring
    · have hlt : y < x := lt_of_le_of_ne h hxy
      rw [ite_eq_right (not_lt_of_gt hlt), ite_eq_left hlt, ← neg_smul]
      congr 1
      ring
  rw [← Finset.sum_product' (f := G)]
  refine Finset.sum_involution (fun p _ ↦ p.swap) (fun p hp ↦ ?_) (fun p _ hne heq ↦ ?_)
    (fun p hp ↦ ?_) (fun p _ ↦ p.swap_swap)
  · rw [Finset.mem_product] at hp
    rw [Prod.fst_swap, Prod.snd_swap, hanti p.1 p.2 hp.1 hp.2, neg_add_cancel]
  · refine hne ?_
    have h : p.2 = p.1 := congrArg Prod.fst heq
    simp only [G, ite_eq_left h]
  · rw [Finset.mem_product] at hp ⊢
    exact ⟨hp.2, hp.1⟩

/-- The boundary of a boundary is zero. -/
theorem boundary_comp_boundary (k : ℕ) : boundary R α k ∘ₗ boundary R α (k + 1) = 0 := by
  ext s
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.zero_apply]
  rw [boundary_boundary_single]

theorem boundary_boundary (k : ℕ) (x : ChainSpace R α (k + 2)) :
    boundary R α k (boundary R α (k + 1) x) = 0 :=
  congr($(boundary_comp_boundary R k) x)

/-! ### Acyclicity of the augmented complex -/

variable (α) in
/-- The order complex of `α` is *acyclic over `R`* if its augmented chain complex with
coefficients in `R` is exact: the augmentation is surjective and every cycle is a boundary. For a
nontrivial ring this says that the order complex is nonempty with vanishing reduced homology. -/
structure OrderComplexAcyclic : Prop where
  /-- The augmentation is surjective. -/
  surjective_boundary_zero : Function.Surjective (boundary R α 0)
  /-- Every cycle is a boundary. -/
  ker_le_range : ∀ k, LinearMap.ker (boundary R α k) ≤ LinearMap.range (boundary R α (k + 1))

/-- A contracting homotopy of the augmented chain complex certifies acyclicity. -/
theorem OrderComplexAcyclic.of_homotopy (h : ∀ k, ChainSpace R α k →ₗ[R] ChainSpace R α (k + 1))
    (h₀ : boundary R α 0 ∘ₗ h 0 = LinearMap.id)
    (hsucc : ∀ k, boundary R α (k + 1) ∘ₗ h (k + 1) + h k ∘ₗ boundary R α k = LinearMap.id) :
    OrderComplexAcyclic R α where
  surjective_boundary_zero y := ⟨h 0 y, congr($h₀ y)⟩
  ker_le_range k x hx := by
    refine ⟨h (k + 1) x, ?_⟩
    have := congr($(hsucc k) x)
    rw [LinearMap.mem_ker] at hx
    simpa [hx] using this

/-! ### Degree zero -/

variable (ι : Type*) in
/-- The augmentation of a free module: the sum of the coefficients. -/
def augmentation : (ι →₀ R) →ₗ[R] R := Finsupp.linearCombination R fun _ ↦ 1

theorem augmentation_single {ι : Type*} (i : ι) (r : R) :
    augmentation R ι (Finsupp.single i r) = r := by
  simp [augmentation]

theorem boundary_zero_single (s : Chain α 1) :
    boundary R α 0 (Finsupp.single s 1) = Finsupp.single default 1 := by
  classical
  rw [boundary_single, Chain.sum_carrier, Fin.sum_univ_one, sign_eq_rankIn, Chain.rank_vertex,
    Fin.val_zero, pow_zero, one_smul,
    show s.carrier.erase (s.vertex 0) = (s.face 0).carrier from rfl, vec_eq_single,
    Subsingleton.elim (s.face 0) default]

theorem boundary_zero_apply (x : ChainSpace R α 1) :
    boundary R α 0 x = augmentation R _ x • Finsupp.single default 1 := by
  have : boundary R α 0 =
      LinearMap.toSpanSingleton R (ChainSpace R α 0) (Finsupp.single default 1) ∘ₗ
        augmentation R (Chain α 1) := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    simp [boundary_zero_single, augmentation_single]
  exact congr($this x)

/-- A `0`-chain lies in the kernel of the augmentation map exactly when its coefficients sum to
zero. -/
theorem boundary_zero_eq_zero_iff (x : ChainSpace R α 1) :
    boundary R α 0 x = 0 ↔ augmentation R _ x = 0 := by
  rw [boundary_zero_apply]
  constructor
  · intro h
    simpa using congr($h default)
  · intro h
    rw [h, zero_smul]

/-! ### Order embeddings -/

variable {β : Type u} [PartialOrder β]

theorem sign_map (f : α ↪o β) (s : Finset α) (x : α) :
    sign R (s.map f.toEmbedding) (f x) = sign R s x := by
  classical
  rw [sign_eq_rankIn, sign_eq_rankIn]
  congr 1
  unfold rankIn
  rw [Finset.filter_map, Finset.card_map]
  congr 1
  ext y
  simp [f.lt_iff_lt]

/-- The map of chain modules induced by an order embedding. -/
def mapChainSpace (f : α ↪o β) (k : ℕ) : ChainSpace R α k →ₗ[R] ChainSpace R β k :=
  Finsupp.lmapDomain R R (Chain.map f)

theorem mapChainSpace_single (f : α ↪o β) {k : ℕ} (s : Chain α k) (r : R) :
    mapChainSpace R f k (Finsupp.single s r) = Finsupp.single (s.map f) r :=
  Finsupp.mapDomain_single

theorem mapChainSpace_vec (f : α ↪o β) {k : ℕ} {t : Finset α}
    (ht : IsChain (· ≤ ·) (t : Set α)) (hk : t.card = k) :
    mapChainSpace R f k (vec R k t) = vec R k (t.map f.toEmbedding) := by
  rw [show t = (⟨t, ht, hk⟩ : Chain α k).carrier from rfl, vec_eq_single, mapChainSpace_single]
  exact (vec_eq_single R _).symm

theorem boundary_comp_mapChainSpace (f : α ↪o β) (k : ℕ) :
    boundary R β k ∘ₗ mapChainSpace R f (k + 1) = mapChainSpace R f k ∘ₗ boundary R α k := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single, boundary_single,
    map_sum, map_smul]
  change ∑ y ∈ s.carrier.map f.toEmbedding, _ = _
  rw [Finset.sum_map]
  refine Finset.sum_congr rfl fun x hx ↦ ?_
  change sign R (s.carrier.map f.toEmbedding) (f x) •
    vec R k ((s.carrier.map f.toEmbedding).erase (f x)) = _
  rw [sign_map, show f x = f.toEmbedding x from rfl, ← Finset.map_erase,
    mapChainSpace_vec R f (s.isChain.mono (by simp))
    (by rw [Finset.card_erase_of_mem hx, s.card_eq, Nat.add_sub_cancel])]

theorem boundary_mapChainSpace (f : α ↪o β) (k : ℕ) (x : ChainSpace R α (k + 1)) :
    boundary R β k (mapChainSpace R f (k + 1) x) = mapChainSpace R f k (boundary R α k x) :=
  congr($(boundary_comp_mapChainSpace R f k) x)

theorem mapChainSpace_comp {γ : Type u} [PartialOrder γ] (f : α ↪o β) (g : β ↪o γ) (k : ℕ) :
    mapChainSpace R g k ∘ₗ mapChainSpace R f k = mapChainSpace R (f.trans g) k := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp [mapChainSpace_single, Chain.map_map]

theorem mapChainSpace_refl (k : ℕ) :
    mapChainSpace R (RelEmbedding.refl (α := α) (· ≤ ·)) k = LinearMap.id := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp [mapChainSpace_single, Chain.map_refl]

theorem mapChainSpace_injective (f : α ↪o β) (k : ℕ) :
    Function.Injective (mapChainSpace R f k) :=
  Finsupp.mapDomain_injective (Chain.map_injective f)

theorem augmentation_mapChainSpace (f : α ↪o β) {k : ℕ} (x : ChainSpace R α k) :
    augmentation R _ (mapChainSpace R f k x) = augmentation R _ x := by
  have : augmentation R (Chain β k) ∘ₗ mapChainSpace R f k = augmentation R _ := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    simp [mapChainSpace_single, augmentation_single]
  exact congr($this x)

/-- A chain-module vector comes from `U` exactly when all the chains in its support lie in `U`. -/
theorem mem_range_mapChainSpace_inclSub {U : Set α} {k : ℕ} {z : ChainSpace R α k} :
    z ∈ LinearMap.range (mapChainSpace R (OrderHomology.inclSub U) k) ↔
      ∀ s ∈ z.support, ∀ x ∈ s.carrier, x ∈ U := by
  classical
  constructor
  · rintro ⟨a, rfl⟩ s hs x hx
    obtain ⟨t, -, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hs)
    obtain ⟨y, -, rfl⟩ := Finset.mem_map.mp hx
    exact y.property
  · intro h
    refine ⟨Finsupp.comapDomain (Chain.map (OrderHomology.inclSub U)) z
      (Chain.map_injective _).injOn, ?_⟩
    refine Finsupp.mapDomain_comapDomain _ (Chain.map_injective _) z fun s hs ↦ ?_
    exact ⟨s.restrict U (h s hs), Chain.map_restrict s U (h s hs)⟩

/-- An order isomorphism transports acyclicity. -/
theorem OrderComplexAcyclic.of_orderIso (e : α ≃o β) (h : OrderComplexAcyclic R α) :
    OrderComplexAcyclic R β := by
  have hsurj (k : ℕ) : Function.Surjective (mapChainSpace R e.toOrderEmbedding k) := by
    intro y
    refine ⟨mapChainSpace R e.symm.toOrderEmbedding k y, ?_⟩
    rw [← LinearMap.comp_apply, mapChainSpace_comp]
    have : e.symm.toOrderEmbedding.trans e.toOrderEmbedding = RelEmbedding.refl (· ≤ ·) :=
      RelEmbedding.ext fun x ↦ e.apply_symm_apply x
    rw [this, mapChainSpace_refl, LinearMap.id_apply]
  refine ⟨fun y ↦ ?_, fun k y hy ↦ ?_⟩
  · obtain ⟨y, rfl⟩ := hsurj 0 y
    obtain ⟨x, rfl⟩ := h.surjective_boundary_zero y
    exact ⟨_, boundary_mapChainSpace R _ 0 x⟩
  · obtain ⟨y, rfl⟩ := hsurj (k + 1) y
    rw [LinearMap.mem_ker, boundary_mapChainSpace] at hy
    have hy' : y ∈ LinearMap.ker (boundary R α k) :=
      mapChainSpace_injective R _ k (hy.trans (map_zero _).symm)
    obtain ⟨x, rfl⟩ := h.ker_le_range k hy'
    exact ⟨_, boundary_mapChainSpace R _ (k + 1) x⟩

/-! ### The non-augmented chain complex -/

section Complex

variable (P : Type u) [PartialOrder P] {Q : Type u} [PartialOrder Q]

/-- The chain complex of the order complex of `P` with coefficients in `R`: in degree `n`, the
free module on the chains of `n + 1` points. -/
abbrev orderChainComplex : ChainComplex (ModuleCat.{u} R) ℕ :=
  ChainComplex.of (fun n ↦ ModuleCat.of R (ChainSpace R P (n + 1)))
    (fun n ↦ ModuleCat.ofHom (boundary R P (n + 1)))
    (fun n ↦ ModuleCat.hom_ext (boundary_comp_boundary R (α := P) (n + 1)))

theorem orderChainComplex_d (n : ℕ) :
    (orderChainComplex R P).d (n + 1) n = ModuleCat.ofHom (boundary R P (n + 1)) :=
  ChainComplex.of_d (fun n ↦ ModuleCat.of R (ChainSpace R P (n + 1)))
    (fun n ↦ ModuleCat.ofHom (boundary R P (n + 1))) n

variable {P}

/-- The chain map of order complexes induced by an order embedding. -/
def orderChainMap (f : P ↪o Q) : orderChainComplex R P ⟶ orderChainComplex R Q :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom (mapChainSpace R f (n + 1))) fun n ↦ by
    rw [orderChainComplex_d, orderChainComplex_d]
    exact ModuleCat.hom_ext (boundary_comp_mapChainSpace R f (n + 1))

theorem orderChainMap_f (f : P ↪o Q) (n : ℕ) :
    (orderChainMap R f).f n = ModuleCat.ofHom (mapChainSpace R f (n + 1)) := rfl

theorem orderChainMap_comp {S : Type u} [PartialOrder S] (f : P ↪o Q) (g : Q ↪o S) :
    orderChainMap R f ≫ orderChainMap R g = orderChainMap R (f.trans g) := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext ?_
  exact mapChainSpace_comp R f g (n + 1)

theorem orderChainMap_refl : orderChainMap R (RelEmbedding.refl (α := P) (· ≤ ·)) = 𝟙 _ := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext ?_
  exact mapChainSpace_refl R (n + 1)

theorem isIso_orderChainMap_of_orderIso (e : P ≃o Q) :
    IsIso (orderChainMap R e.toOrderEmbedding) := by
  have h1 : e.toOrderEmbedding.trans e.symm.toOrderEmbedding = RelEmbedding.refl (· ≤ ·) :=
    RelEmbedding.ext fun x ↦ e.symm_apply_apply x
  have h2 : e.symm.toOrderEmbedding.trans e.toOrderEmbedding = RelEmbedding.refl (· ≤ ·) :=
    RelEmbedding.ext fun x ↦ e.apply_symm_apply x
  exact ⟨⟨orderChainMap R e.symm.toOrderEmbedding,
    by rw [orderChainMap_comp, h1, orderChainMap_refl],
    by rw [orderChainMap_comp, h2, orderChainMap_refl]⟩⟩

end Complex

/-! ### The comparison chain map -/

section Comparison

variable {P Q : Type u} [PartialOrder P] [PartialOrder Q]
variable [TopologicalSpace P] [Topology.IsUpperSet P]

variable (P) in
/-- In degree `n`, the comparison map sends a chain with `n + 1` points to its singular
simplex. -/
def compareChain (n : ℕ) : ChainSpace R P (n + 1) →ₗ[R] ConcreteChain R P n :=
  Finsupp.lmapDomain R R OrderHomology.simplex

theorem compareChain_single {n : ℕ} (s : Chain P (n + 1)) (r : R) :
    compareChain R P n (Finsupp.single s r) = Finsupp.single (OrderHomology.simplex s) r :=
  Finsupp.mapDomain_single

theorem concreteBoundary_comp_compareChain (n : ℕ) :
    concreteBoundary R P n ∘ₗ compareChain R P (n + 1) =
      compareChain R P n ∘ₗ boundary R P (n + 1) := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, compareChain_single,
    concreteBoundary_single, boundary_single, map_sum, map_smul,
    OrderHomology.simplex_comp_stdFaceMap]
  rw [Chain.sum_carrier]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [sign_eq_rankIn, Chain.rank_vertex, show s.carrier.erase (s.vertex i) = (s.face i).carrier
    from rfl, vec_eq_single, compareChain_single]

variable (P) in
/-- The comparison chain map from the chain complex of the order complex to the concrete singular
chain complex with coefficients in `R`: a chain goes to its singular simplex. -/
def comparison : orderChainComplex R P ⟶ concreteSingularChainComplex R P :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom (compareChain R P n)) fun n ↦ by
    rw [orderChainComplex_d, concreteSingularChainComplex_d_succ]
    exact ModuleCat.hom_ext (concreteBoundary_comp_compareChain R n)

theorem comparison_f (n : ℕ) : (comparison R P).f n = ModuleCat.ofHom (compareChain R P n) :=
  rfl

theorem compareChain_naturality [TopologicalSpace Q] [Topology.IsUpperSet Q] (f : P ↪o Q)
    (hf : Continuous f) (n : ℕ) :
    compareChain R Q n ∘ₗ mapChainSpace R f (n + 1) =
      concreteMapChain R ⟨f, hf⟩ n ∘ₗ compareChain R P n := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp [compareChain_single, mapChainSpace_single, concreteMapChain_single,
    OrderHomology.comp_simplex f hf]

/-- The comparison chain map is natural for continuous order embeddings. -/
theorem comparison_naturality [TopologicalSpace Q] [Topology.IsUpperSet Q] (f : P ↪o Q)
    (hf : Continuous f) :
    comparison R P ≫ concreteSingularChainMap R ⟨f, hf⟩ = orderChainMap R f ≫ comparison R Q :=
  HomologicalComplex.hom_ext _ _ fun n ↦
    ModuleCat.hom_ext (compareChain_naturality R f hf n).symm

end Comparison

/-! ### The rational case -/

section Rational

variable (P : Type u) [PartialOrder P]

/-- With rational coefficients the chain complex is the rational one of
`TopologyByExample.Slices.FiniteT0.HomologyChains`. -/
theorem orderChainComplex_rat : orderChainComplex ℚ P = OrderHomology.orderChainComplex P := rfl

/-- With rational coefficients, acyclicity is the rational acyclicity of
`TopologyByExample.Slices.FiniteT0.Lefschetz`. -/
theorem orderComplexAcyclic_rat_iff :
    OrderComplexAcyclic ℚ P ↔ FiniteT0.Lefschetz.OrderComplexAcyclic P :=
  ⟨fun ⟨h₁, h₂⟩ ↦ ⟨h₁, h₂⟩, fun ⟨h₁, h₂⟩ ↦ ⟨h₁, h₂⟩⟩

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- With rational coefficients the comparison is the rational one. -/
theorem comparison_rat : comparison ℚ P = OrderHomology.comparison P := rfl

end Rational

end TopologyByExample.OrderHomologyR
