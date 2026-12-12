import factory
from factory.fuzzy import FuzzyChoice

from service.models import Product, Category


class ProductFactory(factory.Factory):

    """Creates fake products"""

    class Meta:

        model = Product

    id = factory.Sequence(lambda n: n)

    name = factory.Faker("word")

    description = factory.Faker("text")

    price = factory.Faker(

        "pydecimal", left_digits=3, right_digits=2, positive=True

    )

    available = FuzzyChoice(choices=[True, False])

    category = FuzzyChoice(choices=Category)
